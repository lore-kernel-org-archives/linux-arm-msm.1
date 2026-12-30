Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621250;
	b=UpPN5hK/M8Ad/lYNo2xFelzXqMpSJveBb5dtijcMX6PUkawfy3h+mwIiP2NoEmSKNwlH
	 SZav9uR8mABfy4DkM2SVRmAW63p049/AZq+eWoPPeisBxwvvZCoGBiPW2QLaH1GNNi9gI
	 kLO46oBc1QhQf1L4D6xOnUlEeJ5uaKtbKmqxznHjPsZFQ9KV+VfDee0EfzorUIfaJ6bRH
	 BWFI34ly5Jx7NdyuIGI2Xvp/f3viFd+9kkhqIS3JKC/er9OFc5JFT53uTBzOf+LFyb0XJ
	 ghcMAjhmqf8xWNWtuOx5pkhtBdzYrg8tZvN4jmsO2d0MZeGvitNGt8V0g9nMxR9EFMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yF0AT/PGyNr+ZrHuupKFYzqTi9xWPoFGb4By6JMA7dE=;
	b=mpyb42zvmGnRmDrUjPDoPRz+/iKWs2q8qN+d7RNy7SJ44A1xK7qXOPlxxDVIdxstGqTo
	 xb4kKJK1CjW6xuHZF2VjhJQtURYyV92hJRAy2tc2IyRO4VHdhOTMPnSfsuU0m09Ki8Qv0
	 O0ZCcZ4JhNAVIUvznFnZMQwmse0BUo60p3o6p1l9qN4MlgF/qNr7WrGE/KFo1Jr6IqqO7
	 ETK+r9ncTiO4hvwylwLpPKyxrN55/mnrNwUsuQfUweqHclzIy7XyTfpMpYdpSag7aiKuY
	 k1wRBqhw7Le1ULIqFnooXIxAaK3R4mBLurEdHw6gmXh4WLTCcVZUpzyPl2ZW91I2EnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B40bag1n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A7B606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B40bag1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B9EF1F000D9;
	Wed, 30 Dec 2026 09:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621250;
	bh=yF0AT/PGyNr+ZrHuupKFYzqTi9xWPoFGb4By6JMA7dE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B40bag1n3GVkfbAsfOSiwMUYNEzHG6A+EwiPIQC89i7JZzP8ogskyUFc3FfUdNiYZ
	 AI7bSDeIhLAP/LLeclEN4OjGl1BnzGbZqn1DrjVPAaIE0qdY66AUrBaPi65nCW0Ag8
	 QQyBLBGfFstZ90lUz9FTRusiWz25TrF7qGrq2Q/EuRQr1exFoTpxWonU+qsnB9lH6h
	 eIwGnJNsgw2/2at3JGdoDQMX/gBWGuAN9jUmPS1dhgXZjXFKd+ayWDr95WrPQq2V30
	 RooP1wvJ8UPhpbmUOWoApHMzyNY2JvHYkdJ0zz3e55L6I1JgEA5Rp8gehP2HyQrYyJ
	 Pk+iG2B/dm8QQ==
Message-ID: <sashiko-outbox-292539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 1/3] media: i2c: add Y700 S5K4H7 and OV13B10
 sensor driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179862046386.17944.14924618852679726786@163.com>
References: <179862046336.17944.16775023229569004881@163.com>
 <179862046386.17944.14924618852679726786@163.com>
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
Date: Wed, 30 Dec 2026 09:00:49 +0000

Thank you for your contribution! Sashiko AI review found 19 potential
issues to consider:
- [High] media: i2c: y700_set_fmt() signature mismatches
  v4l2_subdev_pad_ops.set_fmt
- [High] media: y700-camera: UAF of devm-allocated sensor on unbind with
  open subdev
- [Medium] media: i2c: OV13B10 0x3813 offset mismatches SGRBG10 Bayer
  format
- [Medium] media: i2c: y700-camera duplicates ov13b10 and claims generic
  DT compatibles
- [Medium] media: i2c: y700-camera uses deprecated s_stream and omits
  sensor V4L2 APIs
- [Medium] media: i2c: y700_apply_controls() programs uncommitted
  staging ctrl->val
- [Medium] media: i2c: unbound ctrl_handler.lock races s_ctrl with
  y700_set_stream()
- [Medium] media: i2c: y700_probe() leaves sensor unpowered when
  CONFIG_PM is disabled
- [Medium] media: i2c: y700_remove() leaks enabled clock and regulators
  when active
- [Medium] media: y700-camera: reset GPIO requested deasserted in
  y700_get_resources()
- [Medium] media: y700-camera: missing reset assert on clk fail in
  y700_power_on()
- [Medium] media: y700-camera: non-atomic single-byte writes in
  y700_apply_controls()
- [Low] media: i2c: VIDEO_Y700_CAMERA missing GPIOLIB dependency and
  misordered
- [Low] media: i2c: y700-camera dangling doc refs, dead macro, and chip
  ID mismatch
- [Low] media: i2c: missing DT binding schemas for samsung,s5k4h7 and
  ovti,ov13b10
- [Low] media: i2c: S5K4H7 disables chip ID check in y700_identify()
- [Low] media: y700-camera: -EPROBE_DEFER on missing OF endpoint and
  dev_err() spam
- [Low] media: y700-camera: ignored y700_stop_streaming() error in
  y700_set_stream()
- [Low] media: y700-camera: missing mutex_destroy() for s->lock in probe
  and remove
--

commit 0f79e2230929f943df869ad6ccddab6f30ec4c1d
Author: River Zhou <riverzhou2000@163.com>

media: i2c: add Y700 S5K4H7 and OV13B10 sensor driver

This commit adds a DT-based V4L2 camera sensor driver for the front S5K4H7
and rear OV13B10 sensors on the Lenovo Legion Y700 Gen1 (TB-9707F), along
with register tables extracted from the stock vendor sensor modules.

> diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
> index 25fca08fcaab7..c9729c4234820 100644
> --- a/drivers/media/i2c/Kconfig
> +++ b/drivers/media/i2c/Kconfig
> @@ -891,6 +891,15 @@ config VIDEO_S5K6A3
>  	  This is a V4L2 sensor driver for Samsung S5K6A3 raw
>  	  camera sensor.
> =20
> +config VIDEO_Y700_CAMERA
> +	tristate "Lenovo Legion Y700 (TB-9707F) S5K4H7 and OV13B10 sensors"
> +	depends on I2C && OF
> +	help
> +	  V4L2 sensor driver for the front S5K4H7 and rear OV13B10 cameras
> +	  on the Lenovo Legion Y700 Gen1 (TB-9707F).  The register tables are
> +	  generated from the stock vendor sensor modules and the
> +	  power/MCLK/reset wiring is described by the board DT.
> +

[Severity: Low]
Should VIDEO_Y700_CAMERA depend on GPIOLIB?  y700_get_resources() requires
a reset GPIO and returns -EINVAL when s->reset is NULL, so building with
CONFIG_GPIOLIB=3Dn produces a driver whose probe always fails.

Also, I2C is redundant here under VIDEO_CAMERA_SENSOR, OF omits
"|| COMPILE_TEST", and the entry is out of alphabetical order in both
drivers/media/i2c/Kconfig and drivers/media/i2c/Makefile.

[ ... ]

> diff --git a/drivers/media/i2c/y700-camera-regs.h b/drivers/media/i2c/y70=
0-camera-regs.h
> new file mode 100644
> index 0000000000000..f7ae6c6784c6f
> --- /dev/null
> +++ b/drivers/media/i2c/y700-camera-regs.h
> @@ -0,0 +1,289 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Register tables generated from the stock TB-9707F camera modules:
> + *   qtech_s5k4h7.bin and TXD_ov13b10.bin (ZUI 15.0.418, vendor.img).
> + * Only verified register writes (16-bit address, 8-bit data) are kept.
> + * The two address-zero entries in the S5K4H7 template are not emitted.
> + * Do not edit by hand; regenerate with scripts/gen-y700-camera-tables.p=
y.
> + */

[Severity: Low]
scripts/gen-y700-camera-tables.py does not exist in the tree, nor does
docs/camera-bringup.md referenced in y700-camera.c.  In addition,
Y700_SENSOR_WIDTH in y700-camera.c is unused, the dev_info() at the end of
y700_probe() is missing a trailing newline, and the commit message states
that both sensors probe with the expected chip IDs even though S5K4H7 sets
.check_chip_id =3D false.

[ ... ]

> +static const struct y700_reg ov13b10_init[] =3D {

[ ... ]

> +	{ 0x3811, 0x0f },
> +	{ 0x3813, 0x08 },

[Severity: Medium]
Does setting OV13B10 register 0x3813 to 0x08 shift the Bayer pattern away
from the advertised MEDIA_BUS_FMT_SGRBG10_1X10?

Both ov13b10_init and ov13b10_mode0 program the same crop and flip registers
as drivers/media/i2c/ov13b10.c (0x3811 =3D 0x0f, 0x3820 =3D 0x88, 0x3821 =
=3D 0x00),
where OV13B10_REG_V_WIN_OFFSET (0x3813) is set to odd 0x09 to output GRBG.
Using even 0x08 shifts the vertical readout window by one line to BGGR,
causing downstream demosaicing to misinterpret the Bayer order.

[ ... ]

> diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-cam=
era.c
> new file mode 100644
> index 0000000000000..c2acf44dca436
> --- /dev/null
> +++ b/drivers/media/i2c/y700-camera.c

[ ... ]

> +static const struct y700_variant y700_variants[] =3D {
> +	{
> +		.id =3D Y700_S5K4H7,
> +		.name =3D "S5K4H7",
> +		.init =3D s5k4h7_init,
> +		.init_num =3D ARRAY_SIZE(s5k4h7_init),
> +		.mode =3D &s5k4h7_mode,
> +		.check_chip_id =3D false,
> +		.chip_id_reg =3D 0x0000,
> +		.chip_id_len =3D 2,
> +		.mbus_code =3D MEDIA_BUS_FMT_SGRBG10_1X10,
> +	},

[Severity: Low]
Why is chip ID validation disabled for S5K4H7?  With .check_chip_id =3D fal=
se,
y700_identify() accepts any 16-bit value at 0x0000 (including 0x0000 or
0xffff), risks binding to an unrelated or unresponsive I2C device, leaves
bring-up logging and an always-true at_probe parameter behind, and
contradicts the commit message claim that both sensors probe with the
expected chip IDs.

[ ... ]

> +	gpiod_set_value_cansleep(s->reset, 1);
> +	usleep_range(5000, 5500);
> +	gpiod_set_value_cansleep(s->reset, 0);
> +	usleep_range(10000, 10500);
> +
> +	ret =3D clk_prepare_enable(s->mclk);
> +	if (ret)
> +		goto sk_err_vdig;
> +	usleep_range(10000, 10500);
> +
> +	return 0;
> +
> +sk_err_vdig:
> +	regulator_disable(s->supplies[1].consumer);
> +sk_err_vana:
> +	regulator_disable(s->supplies[0].consumer);
> +sk_err_vio:
> +	regulator_disable(s->supplies[2].consumer);
> +	return ret;
> +}

[Severity: Medium]
Does the sk_err_vdig unwind path leave s->reset deasserted while powering
down the S5K4H7 rails?  Reset is released before clk_prepare_enable(), so if
enabling MCLK fails, all three regulators are disabled without re-asserting
s->reset to 1 first, violating the power-down sequence used in
y700_power_off().

[ ... ]

> +static int y700_apply_controls(struct y700_sensor *s)
> +{
> +	int ret;
> +
> +	if (s->variant->id =3D=3D Y700_S5K4H7) {
> +		u32 exposure;
> +
> +		if (!s->exposure)
> +			return 0;
> +		exposure =3D clamp_t(u32, s->exposure->val, 2, 2520);
> +		/* Stock mode 0 writes 0x0202/0x0203 =3D 0x0002. */
> +		if (s->analog_gain) {
> +			u32 gain =3D clamp_t(u32, s->analog_gain->val, 0x40, 0x200);

[Severity: Medium]
Can y700_apply_controls() program uncommitted staging values into the sensor
by reading s->exposure->val and s->analog_gain->val?

The V4L2 control core uses ctrl->val (ctrl->p_new) as scratch space for
VIDIOC_TRY_EXT_CTRLS, read-only VIDIOC_G_EXT_CTRLS (MIN/MAX/DEF), and failed
VIDIOC_S_CTRL calls without restoring it from ctrl->cur.val.  Because
y700_s_ctrl() ignores ctrl->id and y700_start_streaming() calls
y700_apply_controls() directly instead of v4l2_ctrl_handler_setup(), those
uncommitted values get written to hardware while VIDIOC_G_CTRL still reports
the old committed value.

> +			ret =3D y700_write(s, 0x0204, gain >> 8);
> +			if (ret)
> +				return ret;
> +			ret =3D y700_write(s, 0x0205, gain & 0xff);
> +			if (ret)
> +				return ret;
> +		}
> +		ret =3D y700_write(s, 0x0202, exposure >> 8);
> +		if (ret)
> +			return ret;
> +		return y700_write(s, 0x0203, exposure & 0xff);
> +	}
> +
> +	if (s->exposure) {
> +		u32 exposure =3D clamp_t(u32, s->exposure->val, 4, 3180);
> +		u8 bytes[3] =3D { exposure >> 16, exposure >> 8, exposure };
> +		u8 i;
> +
> +		for (i =3D 0; i < ARRAY_SIZE(bytes); i++) {
> +			ret =3D y700_write(s, 0x3500 + i, bytes[i]);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	if (s->analog_gain) {
> +		u32 gain =3D (u32)s->analog_gain->val << 1;
> +
> +		ret =3D y700_write(s, 0x3508, gain >> 8);
> +		if (ret)
> +			return ret;
> +		ret =3D y700_write(s, 0x3509, gain & 0xff);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can splitting these 16-bit and 24-bit exposure and gain registers across
separate 1-byte I2C transfers tear live updates on a frame boundary?

When an update crosses a byte boundary (such as 0x00ff to 0x0100) while
streaming, the sensor can latch the intermediate value between sleeping
y700_write() calls and produce single-frame brightness spikes.  Using
multi-byte I2C burst writes (or grouped parameter hold) avoids torn
updates.

[ ... ]

> +	} else {
> +		y700_stop_streaming(s);
> +		pm_runtime_put(s->dev);
> +	}

[Severity: Low]
Should y700_set_stream() assign ret =3D y700_stop_streaming(s)?  Neither
y700_stop_streaming() nor y700_write() logs I2C errors, and V4L2 core's
call_s_stream() expects negative stop errors to be returned so it can emit
a warning.

[ ... ]

> +static int y700_set_fmt(struct v4l2_subdev *sd,
> +			struct v4l2_subdev_state *state,
> +			struct v4l2_subdev_format *fmt)

[Severity: High]
Does y700_set_fmt() match the struct v4l2_subdev_pad_ops.set_fmt signature?
include/media/v4l2-subdev.h requires a second parameter
"const struct v4l2_subdev_client_info *ci" before state:

include/media/v4l2-subdev.h:struct v4l2_subdev_pad_ops {
	...
	int (*set_fmt)(struct v4l2_subdev *sd,
		       const struct v4l2_subdev_client_info *ci,
		       struct v4l2_subdev_state *state,
		       struct v4l2_subdev_format *format);
	...
}

Assigning y700_set_fmt to .set_fmt fails the build under
-Werror=3Dincompatible-pointer-types (and would shift arguments and overwri=
te
a live struct v4l2_subdev_state via memset() if compiled without that
error).

[ ... ]

> +static const struct v4l2_subdev_video_ops y700_video_ops =3D {
> +	.s_stream =3D y700_set_stream,
> +};

[Severity: Medium]
Should a new sensor driver implement pad_ops.enable_streams /
disable_streams with v4l2_subdev_s_stream_helper and active state via
v4l2_subdev_init_finalize() instead of the deprecated .s_stream and manual
.open try-state?

The driver also omits v4l2_fwnode_device_parse() and
v4l2_ctrl_new_fwnode_properties() for sensor orientation and rotation
controls, and registers with v4l2_async_register_subdev() instead of
v4l2_async_register_subdev_sensor(), which breaks userspace stacks like
libcamera and prevents ancillary lens/flash fwnode binding.

[ ... ]

> +static int y700_init_controls(struct y700_sensor *s)
> +{
> +	struct v4l2_ctrl_handler *hdl =3D &s->ctrl_handler;
> +	int ret;
> +
> +	s->link_freq_menu[0] =3D s->mode->link_freq;
> +
> +	v4l2_ctrl_handler_init(hdl, 4);

[Severity: Medium]
Is hdl->lock supposed to be assigned &s->lock here?  Without it,
v4l2_ctrl_handler_init() leaves hdl->lock pointing at its private
hdl->_lock, so V4L2 control ioctls and y700_set_stream() hold different
locks:

CPU0                              CPU1
y700_set_stream(sd, 1)
  mutex_lock(&s->lock)
  pm_runtime_resume_and_get()
  y700_start_streaming()
    y700_write_table(init)
    usleep_range(10000, 10500)
                                  VIDIOC_S_CTRL
                                    mutex_lock(&hdl->_lock)
                                    user_to_new()
                                      *ctrl->p_new.p_s32 =3D c->value
                                    y700_s_ctrl()
                                      pm_runtime_get_if_in_use() -> 1
                                      y700_apply_controls()
    y700_apply_controls()             y700_write(0x3500..)  <-- races I2C
      read s->exposure->val  <-- data race on ctrl->val

Because y700_start_streaming() sleeps for over 20 ms after resuming runtime
PM, concurrent VIDIOC_S_CTRL calls can interleave 1-byte register writes
with the init/mode tables and race on ctrl->val.

[ ... ]

> +	ep =3D fwnode_graph_get_next_endpoint(dev_fwnode(s->dev), NULL);
> +	if (!ep)
> +		return -EPROBE_DEFER;

[Severity: Low]
Should a missing DT endpoint return -EINVAL or -ENXIO rather than
-EPROBE_DEFER?  This is an OF-only driver so a missing graph endpoint is
permanent, and y700_probe() logs the error with dev_err() instead of
dev_err_probe(), spamming -517 errors on every deferred retry.

[ ... ]

> +	s->reset =3D devm_gpiod_get_optional(s->dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(s->reset))
> +		return dev_err_probe(s->dev, PTR_ERR(s->reset),
> +				     "failed to get reset GPIO\n");
> +	if (!s->reset)
> +		return dev_err_probe(s->dev, -EINVAL, "missing reset GPIO\n");

[Severity: Medium]
Should s->reset be requested with devm_gpiod_get(s->dev, "reset",
GPIOD_OUT_HIGH) instead of GPIOD_OUT_LOW?

Throughout y700_power_on() and y700_power_off(), logical 1 asserts reset
and logical 0 releases it.  Requesting GPIOD_OUT_LOW deasserts reset while
the sensor rails are still off, risking back-powering the sensor (and on
S5K4H7, y700_power_on() enables all three rails before asserting reset).
Since the GPIO is mandatory, devm_gpiod_get() also removes the manual NULL
check.

[ ... ]

> +static int y700_probe(struct i2c_client *client)
> +{
> +	struct device *dev =3D &client->dev;
> +	struct y700_sensor *s;
> +	struct v4l2_ctrl_handler *hdl;
> +	bool powered =3D false;
> +	bool ctrl_ready =3D false;
> +	bool pads_ready =3D false;
> +	int ret;
> +
> +	s =3D devm_kzalloc(dev, sizeof(*s), GFP_KERNEL);

[Severity: High]
Can allocating struct y700_sensor with devm_kzalloc() cause a
use-after-free when the device is unbound while /dev/v4l-subdevX is open?

Because y700_probe() sets V4L2_SUBDEV_FL_HAS_DEVNODE and omits
v4l2_subdev_internal_ops.release, unbinding the I2C device runs
y700_remove() (freeing ctrl_handler) and devres immediately frees s while
the open file descriptor still references &s->sd.  Closing the fd later
dereferences freed sd->internal_ops and sd->owner in subdev_close() and
v4l2_subdev_release().  Allocating s with kzalloc() and freeing it and
ctrl_handler from internal_ops.release ties their lifetime to the final
close.

[ ... ]

> +	mutex_init(&s->lock);

[Severity: Low]
Should this use devm_mutex_init() (or call mutex_destroy(&s->lock) on probe
error paths and in y700_remove())?  As written, s->lock is never destroyed
before devres frees struct y700_sensor, breaking init/destroy symmetry for
CONFIG_DEBUG_MUTEXES.

[ ... ]

> +	ret =3D y700_identify(s, true);
> +	y700_power_off(dev);
> +	powered =3D false;

[Severity: Medium]
Does unconditionally powering off the sensor in y700_probe() leave it
unpowered when CONFIG_PM is disabled?

VIDEO_Y700_CAMERA has no dependency on PM, and with CONFIG_PM=3Dn
pm_runtime_resume_and_get() in y700_set_stream() returns 0 without calling
y700_power_on(), causing every subsequent streaming start and control write
to fail against an unpowered sensor.

[ ... ]

> +static void y700_remove(struct i2c_client *client)
> +{
> +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> +	struct y700_sensor *s =3D to_y700(sd);
> +
> +	v4l2_async_unregister_subdev(sd);
> +	pm_runtime_disable(s->dev);
> +	media_entity_cleanup(&sd->entity);
> +	v4l2_ctrl_handler_free(&s->ctrl_handler);
> +}

[Severity: Medium]
Can y700_remove() leak the enabled MCLK and regulators when the device is
unbound while runtime-active or while an asynchronous pm_runtime_put() is
pending?

pm_runtime_disable() cancels pending asynchronous suspend work without
running y700_suspend().  Without checking !pm_runtime_status_suspended() to
call y700_power_off() and pm_runtime_set_suspended(), devres teardown hits
WARN_ON(regulator->enable_count) in _regulator_put() and leaves the sensor
powered on.

[ ... ]

> +static const struct of_device_id y700_of_match[] =3D {
> +	{ .compatible =3D "samsung,s5k4h7", .data =3D &y700_variants[Y700_S5K4H=
7] },
> +	{ .compatible =3D "ovti,ov13b10", .data =3D &y700_variants[Y700_OV13B10=
] },
> +	{ }
> +};

[Severity: Medium]
Should a board-specific combined driver hardcoding Y700 constraints (24 MHz
MCLK, 4 lanes, single mode, vendor register tables) claim generic chip-level
DT compatibles "samsung,s5k4h7" and "ovti,ov13b10"?

drivers/media/i2c/ov13b10.c already exists and already acquires reset GPIO,
MCLK via devm_v4l2_sensor_clk_get(), and dovdd/avdd/dvdd regulators.
Claiming "ovti,ov13b10" here collides with extending ov13b10.c for DT and
breaks non-Y700 DT platforms using either sensor with different clocks or
lane counts.

[Severity: Low]
New OF compatibles "samsung,s5k4h7" and "ovti,ov13b10" are introduced here
without corresponding YAML binding schemas under
Documentation/devicetree/bindings/media/i2c/.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862046336.17944.=
16775023229569004881@163.com?part=3D1
