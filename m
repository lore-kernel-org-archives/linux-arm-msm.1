Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621962;
	b=ojDbEU03WjiBPbNBEX2Kxe1Z5NKMGc0neYXK9ox06JQ1QXp6HPuIOxRaeuDTfSoxptpf
	 mxO5e6UNCXCXtJTAKNX5+KyAl3LeUMll6TfFa6eISlfY4nvqP8te04kp0h+/nYww1u3eQ
	 JDEuZvO5ljfnvdzvc9UkW7sPJhCMGeDC89wMGA6l5oxvdWMQ4nx/QSGQ3gqTeI7eiQPal
	 WKVeiZPWeg9AajCM+WL70rJbKkgjX1eP2nXc57qEjSqVah7AP5Mx8sYyFPZfNNexu3k0K
	 /AhrsUKregwC3XNvKKBwLDeTThBolyoZuBw3Wcfl2H4uCnLuskt9KYJW7bmcbBMREhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SQuvT6cBeG38Hk8uWdyirtK1H2pfkfTCybj+bT6JBgY=;
	b=hzBMJAbQA8JZFbCM3syfmcyTs5yv5rWVf590ezB10ewUBVzOtjb1K4ZfeCfMWmbCqtFI
	 +KvbBfZyd4Bo7QbC2Rm9A4wVAnV4mxsG8qXEKnMZ7yM6Kfq4lrWYzdnw5n8KHnmEaWfCZ
	 8dZgfrPZgVbNwCc4rsmt7KZNL80NPGp1xLCFS50diDXPZe/NFufRzqU2zsz7qZ330wP0k
	 ewr3Tw6P0owtZ5LgiM7kyKlkj//yOVZIJV0ORhHKYzkjIRhSkIY8KAprXqvrPDu3CyrGT
	 0dxNKohcH4hEhCVLt+DRkyugHV0E5oWydaRM/nMPy2XUXtq8NMaBszxPcPXGD4n6A1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lrqo2HP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A875606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lrqo2HP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B7401F008B3;
	Wed, 30 Dec 2026 09:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621962;
	bh=SQuvT6cBeG38Hk8uWdyirtK1H2pfkfTCybj+bT6JBgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lrqo2HP2d+pbgR6WC7sfireLHkrLpAEX2P1qNsetL5dfnkwBoIVIRY46tBySy33uY
	 fQBI8LO6Q9M2vNij73gc5DANuS9oF2n/IJMO2xcyQqjUd5YAbROnN1eWkEKXLzRx3+
	 XAja8QZxDhtxcWNmMm2LP/HWsb8p2TAIFaWjR4aGEtebOhLWk0zVQBvou/buw0e+23
	 Agj8nvn4aeerD5/jv54c5LVVau0IXBzWVXFl9XMVOQ8dMF/S4dU0Bt/PFavXHgdfwn
	 oybT2762yg0cSrLqaXoVLuXu0l6vMVRfyAwPWPNhvlHcTUo1+jnG7s+kfCQcHD3nOs
	 oQK3xBuusWO+w==
Message-ID: <sashiko-outbox-292565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 2/3] media: i2c: y700-camera: add GT9768 VCM
 power and focus control
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179862131401.2440.2201445859287109298@163.com>
References: <179862131087.2440.5250241404471846995@163.com>
 <179862131401.2440.2201445859287109298@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:12:41 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] media: i2c: y700_apply_controls() uses staging val and couples
  VCM errors
- [Medium] media: i2c: embed GT9768 VCM in sensor subdev instead of lens
  driver
- [Medium] media: i2c: raw I2C writes to unclaimed 0x0c in
  y700_write_addr()
- [Medium] media: i2c: unconditional VAF and VCM init breaks
  ovti,ov13b10 DT
- [Medium] media: i2c: redundant VCM writes and sleeps in
  y700_apply_controls()
- [Medium] media: i2c: y700_probe() and y700_remove() break power
  handling if !CONFIG_PM
- [Medium] media: i2c: y700-camera: missing GT9768 DAC ramp and
  power-down on stream stop
- [Low] media: i2c: y700_s_ctrl() writes GT9768 DAC before
  y700_vcm_init()
- [Low] media: i2c: y700-camera: non-atomic GT9768 DAC write in
  y700_apply_controls()
--

commit 8c92e65eb043b51434d402b6b59b2dc6cfae87b1
Author: River Zhou <riverzhou2000@163.com>

media: i2c: y700-camera: add GT9768 VCM power and focus control

This commit adds initialization, VAF regulator power sequencing, and a
V4L2_CID_FOCUS_ABSOLUTE control for the GT9768 voice-coil motor attached
to the OV13B10 rear camera module.

> diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-cam=
era.c
> index b2f74ecf9dec9..869f3a42d5e19 100644
> --- a/drivers/media/i2c/y700-camera.c
> +++ b/drivers/media/i2c/y700-camera.c

[ ... ]

> @@ -173,6 +175,59 @@ static int y700_write(struct y700_sensor *s, u16 reg=
, u8 value)
>  	return 0;
>  }
> =20
> +/* 1-byte register address devices on the same CCI bus (GT9768 VCM). */
> +static int y700_write_addr(struct y700_sensor *s, u16 addr, u8 reg, u8 v=
alue)
> +{
> +	struct i2c_client *client =3D s->client;
> +	u8 buf[2] =3D { reg, value };
> +	struct i2c_msg msg =3D {
> +		.addr =3D addr,
> +		.flags =3D 0,
> +		.len =3D sizeof(buf),
> +		.buf =3D buf,
> +	};
> +	int ret;
> +
> +	ret =3D i2c_transfer(client->adapter, &msg, 1);
> +	if (ret < 0)
> +		return ret;
> +	return ret =3D=3D 1 ? 0 : -EIO;
> +}

[Severity: Medium]
Does sending raw transfers to hardcoded address 0x0c via i2c_transfer()
bypass I2C core address ownership tracking?

Because 0x0c is never claimed through a dedicated i2c_client or
i2c_new_ancillary_device(), another driver bound to 0x0c or a userspace
/dev/i2c-* client (which i2cdev_check_addr() will not block) can collide
with or interleave transfers during the usleep_range(100, 150) gaps in
y700_vcm_init() and the split DAC writes in y700_apply_controls().  That
can corrupt actuator configuration or tear the 10-bit DAC position.

[ ... ]

> @@ -273,6 +339,8 @@ static int y700_power_off(struct device *dev)
>  		gpiod_set_value_cansleep(s->reset, 1);
>  		usleep_range(2000, 2500);
>  		clk_disable_unprepare(s->mclk);
> +		if (s->vaf)
> +			regulator_disable(s->vaf);
>  		regulator_disable(s->supplies[2].consumer);
>  		regulator_disable(s->supplies[1].consumer);
>  		regulator_disable(s->supplies[0].consumer);

[Severity: Medium]
What happens to power sequencing and y700_power_off() when CONFIG_PM is
disabled?

VIDEO_Y700_CAMERA in Kconfig does not depend on PM, and y700_probe()
powers off s->supplies, s->vaf, and s->mclk after identification, relying
on runtime PM to turn them back on.  When CONFIG_PM is disabled,
pm_runtime_resume_and_get() is a no-op so streaming talks to unpowered
hardware, and pm_runtime_status_suspended() returns false so y700_remove()
calls y700_power_off() a second time with enable counts already at zero.
Either depend on PM in Kconfig or leave the sensor active in y700_probe()
with pm_runtime_set_active().

[Severity: Medium]
Should the GT9768 DAC be ramped down and placed into power-down mode
before disabling s->vaf?

V4L2_CID_FOCUS_ABSOLUTE defaults to 0x200, so y700_apply_controls() jumps
straight from 0 to 512 on stream start, and y700_stop_streaming() only
puts the OV13B10 into standby before y700_power_off() abruptly cuts s->vaf
while the coil is energized.  Cutting power under load lets the lens
carrier slam into its mechanical stop, and if s->vaf stays enabled (for
instance when shared or held active via sysfs power/control), the coil
keeps drawing holding current while idle.  Stepping the DAC and writing
power-down mode to register 0x02 as in dw9768_release() avoids both.

[ ... ]

> @@ -362,6 +430,19 @@ static int y700_apply_controls(struct y700_sensor *s)
>  			return ret;
>  	}
> =20
> +	if (s->variant->id =3D=3D Y700_OV13B10 && s->focus) {
> +		u16 dac =3D clamp_t(u16, s->focus->val, 0, 1023);
> +
> +		ret =3D y700_write_addr(s, GT9768_I2C_ADDR, 0x03, dac >> 8);
> +		if (ret)
> +			return ret;
> +		usleep_range(100, 150);
> +		ret =3D y700_write_addr(s, GT9768_I2C_ADDR, 0x04, dac & 0xff);
> +		if (ret)
> +			return ret;
> +		usleep_range(100, 150);
> +	}
> +
>  	return 0;
>  }

[Severity: High]
Can reading s->focus->val here drive the VCM to an uncommitted value?

s->focus->val is the transient V4L2 staging field (p_new), not the
committed cur.val.  A read-only VIDIOC_G_EXT_CTRLS query for MIN/MAX/DEF
or a VIDIOC_TRY_EXT_CTRLS call overwrites s->focus->val without restoring
it, so the next stream start or unrelated exposure/gain update programs
that uncommitted value into the GT9768 while VIDIOC_G_CTRL still reports
the old cur.val.

In addition, because y700_s_ctrl() ignores ctrl->id and runs this after
writing OV13B10 exposure and gain registers, a trailing GT9768 I2C error
causes try_or_set_cluster() to skip new_to_cur(), leaving sensor hardware
and cur.val out of sync.  Dispatching only ctrl->id in y700_s_ctrl() and
calling __v4l2_ctrl_handler_setup() in y700_start_streaming() fixes both.

[Severity: Medium]
Does adding these VCM writes and sleeps unconditionally to
y700_apply_controls() regress per-frame exposure and gain control latency?

Because y700_s_ctrl() ignores ctrl->id, every exposure or analog gain
update now performs two unnecessary GT9768 transfers and 200-300 us of
blocking sleep while holding s->lock, and every focus step rewrites all
five OV13B10 exposure and gain registers.  Switching on ctrl->id in
y700_s_ctrl() avoids the redundant I2C traffic and lock hold time.

[Severity: Low]
Can splitting the 10-bit DAC update across two separate 1-byte I2C writes
leave the MSB and LSB registers torn?

If the second write to 0x04 fails, 0x03 has already been updated to the
new MSB while 0x04 retains the old LSB; crossing a 256-step boundary can
also momentarily drive a wrong intermediate position during the 100-150 us
gap if the GT9768 latches on 0x03.  A single 3-byte I2C write starting at
0x03 (as in dw9768_set_dac()) updates both bytes atomically.

[ ... ]

> @@ -379,6 +460,12 @@ static int y700_start_streaming(struct y700_sensor *=
s)
>  		return ret;
>  	usleep_range(10000, 10500);
> =20
> +	if (s->variant->id =3D=3D Y700_OV13B10) {
> +		ret =3D y700_vcm_init(s);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret =3D y700_apply_controls(s);
>  	if (ret)
>  		return ret;

[Severity: Low]
Can y700_s_ctrl() write GT9768 DAC registers before y700_vcm_init() has
run?

y700_vcm_init() is only called on stream start, not in y700_power_on().
If runtime PM is kept active before streaming (for example via sysfs
power/control=3Don), pm_runtime_get_if_in_use() in y700_s_ctrl() succeeds
and writes registers 0x03/0x04 before gt9768_init[] has configured the
VCM mode and timing registers.

[ ... ]

> @@ -576,6 +663,9 @@ static int y700_init_controls(struct y700_sensor *s)
>  		s->analog_gain =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
>  						   V4L2_CID_ANALOGUE_GAIN,
>  						   0x80, 0x7c0, 1, 0x3e0);
> +		s->focus =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
> +					     V4L2_CID_FOCUS_ABSOLUTE,
> +					     0, 1023, 1, 0x200);
>  	}
> =20
>  	ret =3D hdl->error;

[Severity: Medium]
Should the GT9768 VCM be driven as a separate MEDIA_ENT_F_LENS subdevice
rather than exposing V4L2_CID_FOCUS_ABSOLUTE on the sensor subdevice?

Standard Media Controller camera stacks such as libcamera discover focus
actuators through an ancillary MEDIA_ENT_F_LENS entity linked via the DT
lens-focus property and v4l2_async_register_subdev_sensor().  Mainline
already has drivers/media/i2c/dw9768.c for this actuator register map,
which avoids duplicating VCM support inside the sensor driver.

[ ... ]

> @@ -659,6 +749,13 @@ static int y700_get_resources(struct y700_sensor *s)
>  	if (ret)
>  		return dev_err_probe(s->dev, ret, "failed to get regulators\n");
> =20
> +	if (s->variant->id =3D=3D Y700_OV13B10) {
> +		s->vaf =3D devm_regulator_get(s->dev, "vaf");
> +		if (IS_ERR(s->vaf))
> +			return dev_err_probe(s->dev, PTR_ERR(s->vaf),
> +					     "failed to get VAF regulator\n");
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Does unconditionally requiring vaf-supply and a GT9768 at 0x0c break
generic ovti,ov13b10 Devicetrees?

y700_of_match binds Y700_OV13B10 to the generic ovti,ov13b10 compatible,
yet devm_regulator_get() fails probe with -ENODEV when full regulator
constraints are off (or returns a non-NULL dummy regulator when they are
on, defeating the if (s->vaf) guards), and y700_start_streaming() then
aborts streaming if 0x0c does not ACK.  This breaks fixed-focus OV13B10
modules and DTs valid for commit "media: i2c: add Y700 S5K4H7 and
OV13B10 sensor driver".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862131087.2440.5=
250241404471846995@163.com?part=3D2
