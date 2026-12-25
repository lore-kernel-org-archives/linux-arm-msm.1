Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241498;
	b=XbRtbPvzW4LQCFWEP770ED6id2yfMXLw2O1geuvTanzkjhtz/OZw3eO+je5L5qDGYAsZ
	 ph+8jJhrtJaLbwu35BjZ4cbRf35zLkTATYS40H7T9deJ+uTQLXqo7jB8nIBPzg7DCVhGp
	 f2AVwrD7/Xi2CvDuyLF6Zn22PaIPy285cuTD/gneZ2Z81EuqZ2R8SIVuPkU8RDOeHpY37
	 6XNeO18xRIC75EzPZHzEeUZVyNbSrLfojr3m7kNOLeG8T2czOb/4uhWFg/fU8yvqxRKn5
	 fqG2cNEZmOeqdtfSlh1wXAEppUnEl3SaZf1Gs9cuawj24KHWJdc3yi33eUhOSjV7SQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
	b=uqX4CB3rF2uEwy1PEvlytbqPEZYAQ/C2C9IuqBzOLWsM63B2GhGUoWYW2w33WjTypp7f
	 xaF7INavSFVQySafF/W96H8UROh3yX5m63IxcBAGjn14YJMtwDinW5KOz5fPoQvZFSsIL
	 v4bnvwdmEWqjH9ePo+WFZnb+ZiC90pMyjn5Oo1k+wypsAc9ehIv3I0/AK9tb7CJcKB86g
	 VkCxFYA4nrqgL4Bv8pC7J0qwuescktLBHKP4/Q4o0KAAeteOPqhdxI1Dg7WBlpYWrWF6t
	 68iGLwG1ZwTaXcyJLUMSfZjzx1EAyqyKs5lZjMCdrrfzrrhMxgRbLncI8FNq91tRaZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMgGBae4;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8578606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8578606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMgGBae4
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so31996355e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241496; x=1798846296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
        b=OMgGBae4CLzysgaU5vIkEHXh4/uQbsVjXqkPmeqCuhmWsOVoYB+WZvwuPU/AyuiOWk
         CBSL7ndHzWoCiYt6ollInv+iJ4/1Fei0hTE1V143K1x85jc8jY0WUfSSXPDOgvz8O6UE
         0kIuGbexKMSd7SkzJ5HnBir9vNHfu5bWO77lD8MZf6X+qmFzjBD44KCM2rkHDTIehTur
         4kmxkcYbzB+0DAEs+LQzIHDlcMEsX9VJqsrT+ikrdWjEbr+UlvtAxlRCGyKNhLlFq8gs
         PF2oRPiJmM10Wsvfv80YkbHVuVO7HrlWaPD4ue3ka2Cur3/B5U4zO8NlZHkUG1h2Sm6c
         0Rwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241496; x=1798846296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
        b=M3y76rae3HZfaozKu39hUx4ez4oebKN/nCy6pGh2vc/kfzPwcnSU8t2XcmDkFq1qRt
         8XGdJAp3+ujxRA2fQNuFAV7gBa+fOLtVJWjh8digvC++fsB0bIaNVmz8usbdvzT36M7h
         B7sVz+OhIHIDriRiNn8UHvr2uGz8WRlNfBurOFy68cY4hgLO5Y65Zi3YxZzZ8iiefAw3
         a1PHdr2q5yl/OeVSdixuMWuLsjw2ZsSpwqPzUQLRhjg0affAYByZYLtvcoycwn1qnbzI
         V0056Rs66EnV6b/1POVV5IUEUVR++fhcswhBT9Ch1+cIY4uUXewQFgFfIOlx1JOq2cUM
         Wd8w==
X-Forwarded-Encrypted: i=1; AL+hErE1EiA5fSVY5nWjjfZe2yEZ8ujV+6cczLg1aXu68AJyXAeYcOpBrTC38GU+uuUvQRnoTyWQCji+ixB5q4Zq@vger.kernel.org
X-Gm-Message-State: AB4q+uGOQz9c5XYe8hA3jWOFDqsUSd4710Aw+MsFethwvmYiTaXoV9Dw
	ucl74Qhi+5Xz1dgBRKIWbL9t48s0c3chX4fzakzyj4g25skxtiSeEF4=
X-Gm-Gg: AZFdTZdmNcSe3j4tLuerDHanBjw3uDPj6k0ExiVhhcXdwnxLCBaqf5uvYoFTPMZrh/L
	bLNX7Kk6j9L5pGpVmVRC8RL7najq/j0a0DxBoCYyk6tqvKv7BRqXqWE1UhXdXyeidvRA0C69/eJ
	6H8oowQK9Uc/cuPt3OMASLduU0Cer2T2xwUWkQwPMDfUI6jh7SHO9qSJq9vWxZ7WRaWZwv5Diac
	4jMDLQE/GG+rhfL32N8yYHPY8P+YtJ55p71wcyDCw6qw3q1C5XfM7FKJyjE+oIIdFo3kiS+a349
	A0jDw61z2BZagqA58I7eQV78xbxtw15o6rUSCmjKMN8b+cMsM2OfPlu8pRGY/Z6nuUxfvH0lvNo
	cSWjzDTH8gckTexarMadpD0oPwCL2BF6tF3d3a/vh4cdMq+qPcjDkfpgFx7unEVXEVfJ4e6sWMC
	vrdOZnz/gjd8bm6LwrZQcQiVYKN5lxpgbanLdhyyEnT5UaSvi/zUrBtwikBZQi/s9/+jUxAnwms
	EbqNvzcTGkljl7UNuD72qVHwMS3LXBJaEIDWCXznNVXIdc0ZUDhlGFceWv1+L2dlOuJ//3e2LxH
	LOk4+tF6w5wa1b7J6f/tITx1UivudeIL23aIizMF1vgtGJNTLcpazCky+87kaLOHEZf+dxiC/RL
	9TdtRWt7KOOXZrLjn+AYu9yewvgYuKpL/rpohNPhA
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr202244725e9.11.1798241496117;
        Fri, 25 Dec 2026 15:31:36 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:31:35 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/msm/dp: support non-aux-bus eDP panels and bridges
Date: Sat, 26 Dec 2026 00:31:25 +0100
Message-ID: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently the MSM DP driver only puts a controller into eDP mode when an
aux-bus/panel child node is present in Device Tree, and still performs
an unconditional AUX DDC EDID read in the HPD path even when is_edp is
set.

On boards that connect a non-aux-bus eDP panel or an eDP-to-LVDS bridge
(such as nxp-ptn3460) to port@1, the controller is misconfigured as
external DisplayPort and overwrites the panel/bridge display_info in the
HPD path.

Patch 1 skips the HPD DDC EDID read and EDID-based sink request handling
for eDP outputs.
Patch 2 checks the downstream DT graph from port@1 during probe (walking
past transparent DRM_MODE_CONNECTOR_Unknown bridges such as the QMP
combo PHY drm_aux_bridge) so eDP panels and eDP-to-LVDS bridges without
an aux-bus node are properly detected as eDP.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (2):
  drm/msm/dp: skip DDC EDID read in HPD path for eDP
  drm/msm/dp: support eDP panels and bridges without aux-bus

 drivers/gpu/drm/msm/dp/dp_display.c | 159 +++++++++++++++++++++++-----
 1 file changed, 135 insertions(+), 24 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.50.1
