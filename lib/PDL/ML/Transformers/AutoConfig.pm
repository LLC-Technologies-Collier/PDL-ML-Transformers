package PDL::ML::Transformers::AutoConfig;

use 5.016;
use strict;
use warnings;
use Carp qw(croak);
use File::Spec;
use JSON::PP qw(decode_json);

our $VERSION = '0.002';

sub from_pretrained {
    my ($class, $dir_or_file) = @_;
    croak 'model directory or config.json path required' unless defined $dir_or_file && length $dir_or_file;
    my $path = -d $dir_or_file ? File::Spec->catfile($dir_or_file, 'config.json') : $dir_or_file;
    open my $fh, '<:raw', $path or croak "Cannot open $path: $!";
    local $/;
    my $raw = <$fh>;
    close $fh;
    my $data = decode_json($raw);
    return bless $data, $class;
}

sub model_type        { $_[0]->{model_type} }
sub hidden_size       { $_[0]->{hidden_size} }
sub num_hidden_layers { $_[0]->{num_hidden_layers} }
sub vocab_size        { $_[0]->{vocab_size} }

1;

__END__

=head1 NAME

PDL::ML::Transformers::AutoConfig - Read a model's config.json

=head1 DESCRIPTION

The object is the hashref read from the file, so any setting without a method of
its own can be read as C<< $config->{name} >>.

=head1 METHODS

=head2 from_pretrained

=for ref

Read the configuration from a model directory or a file.

=for usage

    my $config = PDL::ML::Transformers::AutoConfig->from_pretrained('/srv/models/gemma');

=head2 model_type

=for ref

Return the model's type, such as gemma2.

=for usage

    my $type = $config->model_type;

=head2 hidden_size

=for ref

Return the size of the model's hidden states.

=for usage

    my $n = $config->hidden_size;

=head2 num_hidden_layers

=for ref

Return the number of hidden layers.

=for usage

    my $n = $config->num_hidden_layers;

=head2 vocab_size

=for ref

Return the number of tokens in the vocabulary.

=for usage

    my $n = $config->vocab_size;

=head1 COPYRIGHT AND LICENSE

Copyright (c) 2026 by Google LLC. Same terms as Perl itself.

=cut
