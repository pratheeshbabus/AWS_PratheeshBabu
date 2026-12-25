resource "aws_key_pair" "tutedude_key" {
  key_name   = "tutedude-part1-key"
  public_key = file(pathexpand("~/.ssh/tutedude-part1.pub"))

  tags = {
    Name = "Tutedude-Part1-SSH-Key"
  }
}
