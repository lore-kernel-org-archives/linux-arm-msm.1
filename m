Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318787;
	b=MXV7vBqQ2L1dcpFrE2WV3F2bHR15pxDd+ouxaaQ+cULzMaHWNLsEbGpIJ0itUrdOQ7vM
	 1N6guVRZVm5AHab28c+5AL5SGk/1uXAC3grDJPI66yR5Wl0pjyLWYH1hTmXf4/+8y7hNS
	 lMLMNIedQ9CmQWjVVTkTFHj6IXCqv7zxn2vXj5JVBoE8xxmdPqFErYCmuLbTaFS7PLnCl
	 6GclY44IunFQj0uvuzLaqV/dn8FZz1u4NKOV9OM9XLGcRbY22jyf/Z7Se1RsoB2j20b4l
	 umZNjiaenwCzsdSGyLUWCHH5VcU5O+/SrE2OZHoaWAac7qs/+ExxBIMJbEnr2Z2erUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4DDMVSpuo3EzasqX0h/wm1V3CLdpC6JdJbDTJ5zPZIA=;
	b=So05/tae7VMbfew/GX3xpVcxzVHXp53R0vSlag84QPGi0SAv2dpE46FcN2xiriVMnreS
	 z272ATSDwYGP6mFLAvZcdBLam9cbeiYCjpFcU0dGLVVMFNjsmLmpp5Anz2aw6ghEjDV2p
	 hO8LipLV8fyoYNK/YrIBlirwLrqGYR3X51nqY+HT8BmG5urtxTj6OuEy9nIJnXe+yclfG
	 AeeUcdu7t0eV+Qjwa5CrR4ZDRrjwokHJwZvdLWVYSFiKSWP5Ss1xEH+RUsfifFxFZxl8K
	 fp+dBGMqZw8JgMCCT3xw3+aD34slAbDuPPvtvXRstQ0OpsriiotO6YpxBdw0Mx4FGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdYugrvv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kf0GEnuP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5868A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5868A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdYugrvv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kf0GEnuP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GePE726360
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4DDMVSpuo3EzasqX0h/wm1
	V3CLdpC6JdJbDTJ5zPZIA=; b=WdYugrvvj1x60aGCviPwJRyxQRXxqNaYql0ME/
	Fuppf7rQxkgONAJUc7VolsUT5lIpK8T2cjeZdJCfBbfl216f7cJZ+ISNOzOxFoKi
	yuuSc+jeQkgOohapeFLPGvdgHX7raBHd0bPeuU6FJwPsuoPyG3YkLACThUpGHoCn
	I6Hl9ggiZeNeUrzk8QjN37b1LMQhN0vcWpHWZ4Lk05F4GXFlu7ccPmDfpcvFhYq6
	Lrx+tn2JFBxO2BJxvHkZyeivpLbVidbshl4rqO/Vi0yFSDTc51p0We72vw6BThq8
	PQRphWCfzDsKko647CpdtPggiRxVZj2rYUIo+GzwH6/OycXQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhs8yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso717646a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318785; x=1797923585; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4DDMVSpuo3EzasqX0h/wm1V3CLdpC6JdJbDTJ5zPZIA=;
        b=kf0GEnuPdcr6MkeMFs682EQV7UYlTecV7J4EM3C7TjgQWQsbbX+TjRbqBUmDmNqknW
         JUiO8svBlJNQg2u/dwq9mB2ynnBUBf6iE+Ble+aXcFPL4qW04/KFEv3GDIiP+BCp2Yxy
         XEOh4i6bINSToWdbZX43KHq8Ttd3vLasbGkTwpfL6OzrHXrf0Ipj8pq987y15EUjqHor
         M5z6mGQxkNpl4BO/3NqTyg0RB+bb6ymeacoI52UREEtcHz0ZRWJFYcEEF9zv3DpDs0is
         mzryG1HBXnlDhafUZZHxzlbZo3ms7Ba/BlKguRcJkFTI010kcvsLk+3WCHpsT2qrZgTT
         +EyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318785; x=1797923585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4DDMVSpuo3EzasqX0h/wm1V3CLdpC6JdJbDTJ5zPZIA=;
        b=KivC5LzPbUkFcfrQg/bB7vrbb614Pc+fDWnN7ztip86TiP9o52UIPgUnVFnIiU7scS
         RP6/iEN+6cu47uKPl6Pvr9ooJqpG/4SYvrzKQ6iT3CF6MV2Dt41ehRcKakysURCsghvh
         D+6OK4Y3vxMZvOBRgmrBnZAPoIoBvcmLZkZZq9b6ip4N3ijz82yU5KO9XrBu2Uv+c/dd
         1mAFqLzSHqi4VjpCSY5AtiKUxiju1sNOet4B1lbXaimjt4Ty3uurhd/H3GknvoMVDtel
         STuMnuTFvuGpdmOEt4flhPJu+mPoM43j4MGOU2/WDPt4KmRwUsDL5Egj1BZo2MHgR8oR
         wmQQ==
X-Forwarded-Encrypted: i=1; AL+hErF/uzZpY4GQVql9jZQsGvYHLFzssg382Li8UFGjGp7EWLtvtrJW/znK66x8hMSatzzCAQbpCfnJkWDGi1Ck@vger.kernel.org
X-Gm-Message-State: AB4q+uEXQTIiH0w0aw3NUPHEjMArVmpTCEmIRLelKXm581yYEvBi+X69
	1W2y1I35yCtm9cJozNNSHV3gG1otn+wyECbN+IgDnDk56ydemqF7tEuZhnGuoFIjETNOgYeu9wo
	cFLaUZEo5nrcKQ5xxGv+7Zx/gbavMin9PlX56I9EtKMuH+vWrHSOO/W4fl1xGvmbgvyfS
X-Gm-Gg: AZFdTZeJUCvk7st2wL8hWc4ae7r13KTjoCtWPkazbT06xTGUzcLQyKwy86jZv7XaiCJ
	TyWrIzva6IYYK9BkxygxXMuOSfo36FsQcpL7OIgOxEaElQUXEG+cb81jBk5sNCSJzpdkQzWmScw
	xMDFZa9UjbLpx6fnRrb8+z+6PUUBk7zAQGrbt9CabwFh8T3rmklF8rGq6qmZjrj6FGKd9ajwATP
	GikHF9/JpqZ1zWqxQkwRGmIU0cmt+bR0nYdUvv8ospEUi7H9SXQN9jVtFc0awxypftQsqVB6MdA
	zp9JK6UK1Te0HNH9vVs/s8hI07MNEd1QENeNcMQqgjGT1I2QOfbwau036ZqX3RrkEd6j7nO4mbM
	gYgnGt9o9GgdFHS914IKIFjCMF9NYPvHMVH7R9MMU0iOOPGNtRvbeBXiMPtUGGGIiQsrL8odlUN
	Kj
X-Received: by 2002:a17:90b:588c:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b931d0032amr837063a91.27.1797318785017;
        Mon, 14 Dec 2026 23:13:05 -0800 (PST)
X-Received: by 2002:a17:90b:588c:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b931d0032amr837043a91.27.1797318784460;
        Mon, 14 Dec 2026 23:13:04 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:03 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v3 0/4] Add Parade PS195 bridge support to enable HDMI on
 Glymur/Mahua/Kalambo CRDs
Date: Tue, 15 Dec 2026 12:42:42 +0530
Message-Id: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGroIGsC/23NQQ7CIBAF0Ks0rKUptAV15T2MCyiDxUhRaImm6
 d2FutGkm0l+8v+bGQXwBgI6FjPyEE0wbkih3hWo68VwBWxUyohWlBFCKLainwTulTV4D8Bb2Wh
 FDwKlwcODNq8VO1++OUzyBt2YhdzoTRidf6/fIsm9TTgSXGHZsFpxSZTicHIhlM9J3DtnbZkOy
 n6kvwL7E2gSKtkKzaQ+AK82hGVZPu3lfN7/AAAA
X-Change-ID: 20261112-mahua-hdmi-8ee75b4fd29a
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=3467;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=iuHJ1y8I88lmXvlQqM8TJhWeC2oIWrbdqqyLr8doz3Y=;
 b=XHNcmQpNCKBgiy4QELA6/OA/vfdmggLjDIOu0FzW1LqHTlmbYLzr1deEJfO4BGwXYZzzevi5t
 XRhPheC3CJHC2KAnrw5crbAF6olnF3lmgLcrOP4HfP7BDjE2Tu07I2y
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX+57U4W1i3ufX
 AZzIOMil7WbxNrhwiSRKiWB/69E2Toh8y5edTqAid4yGtqp+YLIA9e/oMplXMT7h9xKmCQGEJlk
 Pw62D+uFCO1+687j1RsKkk9E8Jke4DuHOjESRA3zGtr0+FVIAGwq242oGrVdo3MSLFVR1hlnFlI
 cK+JRoUwLbnvg5K/JGUC7mkLN1EQjdMu7VaZ+mNzkB7R7eaCaZl56dDR34SC4sLV4ETRfolsSX/
 8jHGiebZqzPz6oRuis43HcbUMmFvFZCOhWFN82wArzkJZ7B8nVY0J+y9H7M/MbihEaLRj6p8sdM
 2+a1PlaOHdM9G9O1VaJzK0aUsCUWM3Tp/2n197nawIZrKhCzvs30wqhYQnZb43g03qVrRpucYbK
 ccqSsH275xz9EEU7tIGQTF6OSpAicYZMWOEJOSA3Hn85Yuoz6JE08KRa41M2NV/8MUKqQ/NWAgv
 qE+sjGsniYHJFk7BxsA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20e882 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=P1BnusSwAAAA:8 a=pGLkceISAAAA:8 a=P-IC7800AAAA:8
 a=e5mUnYsNAAAA:8 a=Vl28STUz-e5Og-itK1sA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=D0XLA9XvdZm18NrgonBM:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: bFq3IKiKfrrcouBNTrgak3A1kfD062nO
X-Proofpoint-GUID: bFq3IKiKfrrcouBNTrgak3A1kfD062nO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX0nMnhHFH916S
 rMBrE0LH4bUSc8B2U3Gmece8v5JwBTBnpP+ssVbH+7/sXwJmZScWMSRW4zlT6g89z13y7YEBo8k
 EJIJD3sc/9a8Cd/HWTVPJKKuNhLMDKc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028

This series adds initial Linux support for the Parade PS195 DP-to-HDMI
bridge and uses it to enable HDMI on the Qualcomm Glymur CRD family
(Glymur CoB/SiP, Mahua, and Kalambo).

The PS195 operates autonomously using firmware loaded from external
SPI flash — it handles link training, EDID access, and hotplug detection
without host register intervention at runtime, so no existing bridge
driver fits its power-sequencing and reset model.

It introduces:

- a DT binding for PS195 (supplies, optional reset GPIO, and port graph),
- a DRM bridge driver that implements PS195 power sequencing and PM handling, and
- arm64 integration (defconfig + shared glymur-crd.dtsi wiring) so all three
  variants can route DP over USB2 QMP combo PHY to HDMI through PS195.

---
Changes in v3:
- Drop the DT deps as required changes have been applied.
- Drop the driver deps change as DT change can not depend on driver changes. (Krzysztof)
- Rebase onto the latest linux-next tag, next-20261214.
- Link to v2: https://patch.msgid.link/20261116-mahua-hdmi-v2-0-0b5af6bf9e70@oss.qualcomm.com

Changes in v2:
- Converted the driver from a platform driver to an I2C driver
- Replaced the platform hdmi-bridge root node with a proper I2C child node under &i2c13
- Chane the order of power on and reset action in the driver (Krzysztof)
- Link to v1: https://patch.msgid.link/20261112-mahua-hdmi-v1-0-b463d7b1dd7e@oss.qualcomm.com

To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Robert Foss <rfoss@kernel.org>
To: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
To: Jonas Karlman <jonas@kwiboo.se>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

---
Mahadevan P (4):
      dt-bindings: display: bridge: Add Parade PS195
      drm/bridge: Add a driver for the Parade PS195
      arm64: defconfig: Enable the Parade PS195 bridge
      arm64: dts: qcom: glymur-crd: Enable HDMI output via PS195

 .../bindings/display/bridge/parade,ps195.yaml      | 111 +++++++++++
 MAINTAINERS                                        |   7 +
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 147 +++++++++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   6 +
 arch/arm64/configs/defconfig                       |   1 +
 drivers/gpu/drm/bridge/Kconfig                     |  10 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/parade-ps195.c              | 204 +++++++++++++++++++++
 8 files changed, 487 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261112-mahua-hdmi-8ee75b4fd29a

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

