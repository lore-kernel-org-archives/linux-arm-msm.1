Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763868;
	b=PRmumZIjAWeesLg7peysRmHM6x+eDZFU0wHjSeRhsWLQK6Q0zm6Cj9JigH8KDY/2Ccg3
	 SoPKUlr6xKO9U8uuGiZnb639/rSmZg1g/NGHV1/Cg+iXdi830ejweLwvugFjir2u6VHAo
	 bkAmwX6X9YCbzW4RQZmFAJQdhu15GDfM0psDv+FdTkMLMFa8fLGt+KQwcW/JTGPHVl/iQ
	 l/wmlvCEQ7GnFUeY7QHKjfVsDfQbdmEJUITQgsM5i+yafOx4VJsysWz/uLxZHlUG+Cdxq
	 /ik3FntSqGeBQ7GG57/nPpmmZTzBHQ7wT+e8Ay/b65tapfEqFhpQNsjQYC8od1A4Gpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763868;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1QXa3pTBiYTystdCvp8scBpHVq6ObJOE0fkbs6KnCPg=;
	b=P1/WC/XusfI6bGmH9wdeHo9uiSkRB2dZEp1Ersy+jo4FZSOHfePH5XeIBQ2jsehoYI3c
	 0KMM5mzs3zD5elaNc1FTdtXX2oJtRp6ZKmkjlcJ2xYOqlg4EMS736GOApmbTUFm/YlICo
	 awDR9fuYRTcqwoNmhBffyOM3T4TL4VlKIKAYrwdBfRV5m+uCzt/UvU4Dlgc6nhybcFDj9
	 dEV2Oh2xZiNpDD9s4M9xKG8M86T142ufUL5p3ISzdgJh0eq4uSlDvyRAQnzlN+cs2fK73
	 lX7SWnt2F9h3NGpGAF0aZjqTPp/9/ixZzZC8f4n+qbV3WW0eKygMgcIA7EnDB6wmGcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvxQBPCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE770606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 21:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvxQBPCD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796763867;
	b=Ixfbs1d7JOkB0Utu9EyYs5oGmWByGP48+xA4bNUgay1piuUuMgw6A7bazpnqNISCWLAc
	 +Jr6XUe8Ib0m+kVaTfdHQ+QObxwkz809ozPr9hWjcUONwAeeg+x8Si6X9JJb+hIZlk2yG
	 Z3JFM+GVHJkdabNXV+7IkS6NCTy10TFyLRwPPPL1y2IhRDjCVQQ16vDcpNJSDfOZ4kB++
	 7lQoLLocm7lH4YSLOnDwGsRUzjUMLqyzeu+pMG+WzsOBIlUVGq8uu/rOdBzg/RKK9lX7p
	 pQgN5TCnetuqHnrLRTmvcRrM3NRgg6OogfP4DpgBUNE+UxeE94vwLrM7HyQDRYiKX1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796763867;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1QXa3pTBiYTystdCvp8scBpHVq6ObJOE0fkbs6KnCPg=;
	b=s/M27gydrauhWoifct88Zk1dnVHOxqBvKFPE8sXvG+rkILmE9f9rBB/1yBE4gB7DXu/b
	 IoLeY8wfIyvU39uQJY/sV2VxH7UhHwrS/hlbQTBJ5l0JIOSEgEAP9E4A9S4SZPHbwidVu
	 /ZPY3z/er8mFNe+iakZIvjSM3ldKeby2okjHZucuZb1u+adAWidBp0sD8OAHbfTCGJpoC
	 iPnudHVyDAsUfdH8P4C/Zk4Ab6Y3K4jRXZIle/WNcbZ0i0Q71Qp/dc0wvvjaWLI8QYUPr
	 UdZhA6jjaHX9VIryx51XkJ8rzGosrjq2VLy2rWtJt6bDr5u6GzdqeoPm+jV8lVbXowg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C6FF1F00936;
	Tue,  8 Dec 2026 21:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763867;
	bh=1QXa3pTBiYTystdCvp8scBpHVq6ObJOE0fkbs6KnCPg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cvxQBPCDw5zrfYTFpiaeJw5sNWiElNiPqAq7QHQ27V0O/isgX5bcxQ+45NtuACLn+
	 fQ931i+lSGGhKOK69q6ROHLBN2uAYAHPG7O60BxwyPL/MtAki8tEYLQVs/H0aUNGup
	 EGltriB8OV+ex4Hu4IOp3FVlPUEe2hq/5EJxyQoDf5ckGNYE8xia/aa30xlBWdpSdM
	 wIpM5M38SG69Gj6b+NugAgXog/voJ1QvVKmNQuC5PcWa7Kun8pKBzYRb1nT3JqciJ1
	 iMQip6nyQi0aFwFhuNKgePm863weKrGDBZ3LsW8C7i3WsMuCtMYjkYE436/Kq2JCdW
	 81Waqwz/haL+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BE3D515A8;
	Tue,  8 Dec 2026 21:04:26 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 22:04:19 +0100
Subject: [PATCH] drm/msm/dp: stop audio before the link goes idle
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-upstream-dp-audio-order-v1-1-95a3565d0e47@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM3QqDMAxGX0VyvTAt6H5eZewitnFmYJWkHYL47
 rPb5fn4ztnAWIUN7tUGyh8xmeMBzakCP1J8MUo4GFztusbVV8yLJWWaMCxIOciMswZWdLfh0ra
 N73wgOOxFeZD1V348/2y5f7NPJVcePRljrxT9WKbIazpPZIkV9v0LEVmBh5kAAAA=
X-Change-ID: 20261208-upstream-dp-audio-order-29f7551c6cda
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796763866; l=2790;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=KtbQtd6J17v6n06trQBXnb23DyRIrWX3skO9E9tLJpw=;
 b=e9FpyVnO1FmfeCB+AsSNS7DkAT07GTQCtiOWswXpYm5ll7p/BgfMGFMQCl2zcmE6GUqz0X6Db
 F8E4wmiROKDBbO0eCBFd/QXkrk49KvYjwfQCQJ1UH8a7yaWtgXpHKld
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

When the display is disabled, msm_dp_display_disable_helper() idles the
main link (push_vcpf) and only then, from .atomic_post_disable(), tells
the audio side that the sink is gone and waits for the stream to stop.
On the Qualcomm DSPs that feed DisplayPort audio, the DSP's DisplayPort
port stalls as soon as the link is idle: stopping it then fails
("failed to stop APM port") and the DSP refuses the next start, so the
monitor stays silent after the display comes back (DPMS off/on, a mode
change) until the sound server restarts.

Signal the unplug and wait for the stream to stop before idling the
link, while the link still carries audio. The later call from
.atomic_post_disable() finds audio already disabled and does nothing.

Tested on the Xiaomi 13 Ultra (SM8550, DisplayPort over USB-C) with
next-20261207 and out-of-tree board support, together with "ASoC:
hdmi-codec: restart a running stream when the sink is plugged again",
with a tone playing on the monitor through PipeWire: DPMS off and on
now resumes playback on the monitor with no DSP errors; without this
change the DSP refuses to start the port again.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
Companion to "ASoC: hdmi-codec: restart a running stream when the sink
is plugged again", sent to the ASoC list. With that patch alone, DPMS
off/on still left the DSP refusing to start the port; with both, DPMS
off/on, mode changes and suspend during playback all resume on the
monitor (next-20261207, SM8550). MST streams keep the old order: I have
no MST setup to test.

Based on next-20261207 (the MST series up to "add link_ready to manage
link-level operations" as applied to msm-next); the code touched here is
unchanged in the MST v10 posting.
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..99bd6eef646f 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1626,6 +1626,10 @@ void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
 	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)))
 		return;
 
+	/* let an open audio stream stop while the link still carries audio */
+	if (!msm_dp_display->mst_active)
+		msm_dp_display_audio_notify_disable(dp);
+
 	msm_dp_ctrl_push_vcpf(dp->ctrl, msm_dp_panel);
 	msm_dp_ctrl_mst_timeslot_setup(dp->ctrl, slots);
 	msm_dp_ctrl_mst_send_act(dp->ctrl, msm_dp_panel);

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-upstream-dp-audio-order-29f7551c6cda

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


