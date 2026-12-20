#!/usr/bin/env perl

use strict;
use warnings;
use File::Find;
use File::Copy;
use File::Basename;

find(sub {
    return unless -f $_ && /-(1920x1200)\.fvwm$/;
    my $new = "$`-2560x1440.fvwm";
    copy($_, $new) or warn "copy $_ failed: $!";
  }, '.');

