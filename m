Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621096;
	b=W3KPXlzMEC0iKxuUP7cIiheg1Ii5XRqZ5zqTNofZmnknyJ9Qx5uIAwIoEwvXnbZjbVep
	 8U2ev6tneQTXmz4ZAbK0O/NBaJSbtH7YH4imcTedwD9h6wCdRNm3JcbOhvAgDDKk4QPCk
	 zry0VojPvL5Thk6A1RmUcPxr51q2qzQeUyAgBVnIV+h2ki8FWj5ORilCpzWJ3EiCW2KwZ
	 RDpjG2Gs+OHNRO88WrKPBGUCNVqXpohn3j3yGMfCTfGxsPOA585y1EI3kQufMrjNL6OYq
	 6IxsA5B6eIBHpmuNU+YA9f1AlwJC0OCOu/raBZ7fGK65rS0N6Q1fhBO94HB0k/a86Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8TN5rYfWIr4La0LxGgWb3GBU+2hQ+Nglvaxj1wur7RE=;
	b=EmOt88lUdxWhxIO+R0OHDExeye5eeRMR29Q3hFk4maWXK52A4Q6+Y1x1npYksXbh7RYM
	 R1CkbQWzTPFkdOT90eeF5+rWp8tvhCFfzz5RKrJCLC9WUxK1NHEOchi7sbWcMyd4ms81O
	 iCNtJpol6WfUo2xzC125wxqUKgQGMr+WA/zO67EeF4STzCVZPFaBLWGdCX8y5lX9o5JwO
	 U5QJjMofLo+2IueA91p5fsAuL/aAR8rAlVOKJs86b5U7/FDPcE9TfhELyy+OX6nu15Tqr
	 lPISSisS6o0Rnt70wFoA0l0wIbP/0pBSyZLBXHgY43k6RBSdRHnAJiVGtws2rP+gUtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE6F1FTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4EC606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE6F1FTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D51F1F000DB;
	Wed, 30 Dec 2026 08:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621096;
	bh=8TN5rYfWIr4La0LxGgWb3GBU+2hQ+Nglvaxj1wur7RE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VE6F1FTXxC9JbaFA+dwu8iKcN1nXCwtmnMENyb9I7QWwsH1WsRcayaRsRP1Q7l+w5
	 FyWOwOprSf6MXl1XtPgkBnZOyZ8uVGIpqrp3KzOxXtICY3Zm04t+6UaDhpEYYyZrwu
	 o0PLITPvA43/eh0HfIGRQPz5+BQNqoAdUw1qngxuqYNI2XWfh8qZns9mguMq8stpio
	 mSLwYk1oXFTmTR61QQISuixutrb5u8ZR0S8NW6Mt4+6eAMdNb2hA4U/DhfrJsu9ykb
	 5bgNDgPm9EQdzYthOPyZ76GMW9gEqg3fWFsJzStUrOnjsB88sJcKHKlWznXp9+x5/m
	 ElTGeMbXk9CvA==
Message-ID: <sashiko-outbox-292535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 3/3] media: i2c: y700-camera: add hblank/vblank
 controls and selection rectangles
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179862046898.17944.2264440387190287215@163.com>
References: <179862046336.17944.16775023229569004881@163.com>
 <179862046898.17944.2264440387190287215@163.com>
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
Date: Wed, 30 Dec 2026 08:58:16 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: y700_get_selection() and y700_set_selection() miss ci
  parameter
- [High] media: y700_set_fmt() omits required v4l2_subdev_client_info
  parameter
- [Medium] media: y700_set_selection() rejects non-exact crop rects with
  -EINVAL
- [Medium] media: y700_init_controls() never binds ctrl_handler.lock to
  s->lock
- [Medium] media: y700_remove() disables runtime PM without powering off
  sensor
- [Low] media: ov13b10_mode hblank uses assumed 30 fps instead of sensor
  timing
--

commit 0add52eb141f0f7c06d753cea7731b6c43787537
Author: River Zhou <riverzhou2000@163.com>

media: i2c: y700-camera: add hblank/vblank controls and selection rectangles

This commit adds read-only V4L2_CID_HBLANK and V4L2_CID_VBLANK controls
derived from the stock sensor timing and implements get_selection and
set_selection pad callbacks for the Y700 camera sensor driver.

> diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-cam=
era.c
> index 5eaf5fc290ece..d647f0085b32b 100644
> --- a/drivers/media/i2c/y700-camera.c
> +++ b/drivers/media/i2c/y700-camera.c

[ ... ]

> @@ -68,6 +73,14 @@ static const struct y700_mode ov13b10_mode =3D {
>  	.height =3D 3120,
>  	.link_freq =3D 528000000ULL,
>  	.pixel_rate =3D 422400000U,
> +	/*
> +	 * Stock mode0 reports frame_length_lines=3D3196 (VBLANK 76) and
> +	 * pixel_clock=3D422.4 MHz.  Its saved line_length_pclk (1176) is less
> +	 * than the 4208-pixel width, so derive HTS from the same vendor
> +	 * fields: 422400000 / (30 * 3196) =3D 4405 lines -> HBLANK 197.
> +	 */
> +	.hblank =3D 197,
> +	.vblank =3D 76,

[Severity: Low]
Should .hblank be 227 instead of 197 for OV13B10?

ov13b10_mode0 programs PLL2 for a 112 MHz SCLK with HTS 0x0498 (1176 SCLK
cycles) and VTS 0x0c7c (3196 lines), giving a 10.500 us line period and
29.80 fps (matching drivers/media/i2c/ov13b10.c) rather than 30.0 fps.  At
pixel_rate =3D 422.4 MHz, 422400000 * 1176 / 112000000 is 4435 pixels per
line, so HBLANK is 4435 - 4208 =3D 227.  Reporting 197 causes userspace
pipelines such as libcamera to slightly miscompute line, exposure, and
frame durations.

Also, the comment refers to 4405 as "lines" rather than pixels.

[ ... ]

> +static int y700_set_selection(struct v4l2_subdev *sd,
> +			      struct v4l2_subdev_state *state,
> +			      struct v4l2_subdev_selection *sel)
> +{
> +	struct y700_sensor *s =3D to_y700(sd);
> +
> +	if (sel->pad !=3D 0 || sel->target !=3D V4L2_SEL_TGT_CROP)
> +		return -EINVAL;
> +	if (sel->r.left !=3D 0 || sel->r.top !=3D 0 ||
> +	    sel->r.width !=3D s->mode->width || sel->r.height !=3D s->mode->hei=
ght)
> +		return -EINVAL;
> +	y700_fill_selection(s, &sel->r);
> +	return 0;
> +}

[Severity: Medium]
Should y700_set_selection() adjust sel->r instead of returning -EINVAL?

Per the V4L2 subdev selection API, set_selection must clamp sel->r to the
closest supported rectangle and return 0 (only returning -ERANGE when
V4L2_SEL_FLAG_GE/LE constraints cannot be met).  Rejecting any non-exact
rectangle breaks generic crop negotiation and v4l2-compliance, and makes
the y700_fill_selection() call below unreachable for changing sel->r.  For
a fixed single-mode sensor, either drop .set_selection or overwrite sel->r
with the fixed mode rectangle (matching y700_set_fmt()).

[ ... ]

> @@ -601,6 +664,8 @@ static const struct v4l2_subdev_pad_ops y700_pad_ops =
=3D {
>  	.enum_frame_size =3D y700_enum_frame_size,
>  	.get_fmt =3D y700_get_fmt,
>  	.set_fmt =3D y700_set_fmt,

[Severity: High]
Does y700_set_fmt() match the struct v4l2_subdev_pad_ops.set_fmt signature?

Introduced in commit "media: i2c: add Y700 S5K4H7 and OV13B10 sensor
driver", y700_set_fmt() takes three parameters (sd, state, fmt), omitting
the second parameter const struct v4l2_subdev_client_info *ci required by
struct v4l2_subdev_pad_ops.  This breaks compilation with
-Werror=3Dincompatible-pointer-types.

> +	.get_selection =3D y700_get_selection,
> +	.set_selection =3D y700_set_selection,
>  };

[Severity: High]
Are y700_get_selection() and y700_set_selection() missing the ci parameter?

Both callbacks take three arguments (sd, state, sel), but
struct v4l2_subdev_pad_ops requires four:

include/media/v4l2-subdev.h:struct v4l2_subdev_pad_ops {
	...
	int (*get_selection)(struct v4l2_subdev *sd,
			     const struct v4l2_subdev_client_info *ci,
			     struct v4l2_subdev_state *state,
			     struct v4l2_subdev_selection *sel);
	int (*set_selection)(struct v4l2_subdev *sd,
			     const struct v4l2_subdev_client_info *ci,
			     struct v4l2_subdev_state *state,
			     struct v4l2_subdev_selection *sel);
	...
}

Assigning the 3-argument functions here fails to compile with
-Werror=3Dincompatible-pointer-types.

[ ... ]

> @@ -636,7 +701,7 @@ static int y700_init_controls(struct y700_sensor *s)
> =20
>  	s->link_freq_menu[0] =3D s->mode->link_freq;
> =20
> -	v4l2_ctrl_handler_init(hdl, 5);
> +	v4l2_ctrl_handler_init(hdl, 7);

[Severity: Medium]
Is s->ctrl_handler.lock ever bound to &s->lock?

v4l2_ctrl_handler_init() sets hdl->lock =3D &hdl->_lock, and neither
y700_init_controls() nor y700_probe() reassigns hdl->lock =3D &s->lock
despite the comment on s->lock.  Because y700_set_stream() holds &s->lock
while V4L2 core invokes y700_s_ctrl() under &hdl->_lock, control writes
can race with streaming setup:

CPU0                              CPU1
y700_set_stream(sd, 1)
  mutex_lock(&s->lock)
  pm_runtime_resume_and_get()
  y700_start_streaming()
    y700_write_table()            VIDIOC_S_CTRL
    usleep_range(10000, 10500)      mutex_lock(&hdl->_lock)
                                    y700_s_ctrl()
                                      pm_runtime_get_if_in_use()
    y700_vcm_init()                   y700_apply_controls()  <-- races

During the >20 ms startup window in y700_start_streaming(), concurrent
y700_s_ctrl() calls can interleave multi-byte I2C writes (exposure, gain,
or VCM DAC before y700_vcm_init() finishes) and race on reading
s->exposure->val, s->analog_gain->val, and s->focus->val.  Setting
hdl->lock =3D &s->lock after v4l2_ctrl_handler_init() would serialize them.

[ ... ]

[Severity: Medium]
Can y700_remove() leave the sensor powered on when unbound while active?

In commit "media: i2c: add Y700 S5K4H7 and OV13B10 sensor driver",
y700_remove() disables runtime PM without powering off an active device:

drivers/media/i2c/y700-camera.c:y700_remove() {
	...
	v4l2_async_unregister_subdev(sd);
	pm_runtime_disable(s->dev);
	media_entity_cleanup(&sd->entity);
	v4l2_ctrl_handler_free(&s->ctrl_handler);
}

pm_runtime_disable() does not run y700_suspend(), so if the device is
unbound while runtime-active, devres later releases the devm-managed
regulators and MCLK while still enabled, triggering
WARN_ON(regulator->enable_count) in _regulator_put() and leaving the rails
powered.  If !pm_runtime_status_suspended(s->dev), y700_remove() should
call y700_power_off(s->dev) and pm_runtime_set_suspended(s->dev).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862046336.17944.=
16775023229569004881@163.com?part=3D3
