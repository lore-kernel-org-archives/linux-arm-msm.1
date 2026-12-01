Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122038;
	b=3CjpctX1GtjUPvq2EB6s69L03mIxGWs0sJUNsa5lmvRpbTh1J/JMRjqoSpwjf65wNBVf
	 SAWJfkb+MjXQim8SUHC1xkYu5F6WXROJOjDFQGElegi9VucM706EIYrlNRIpyrkvs7Ku0
	 h/n9pH1n6JSU/ki5ni1VZx+uEUZJoBQD9lVteOPErELcpOztzlZjHb0Ync0kQa8Bfs9T+
	 WFkh/4HXgI0flR/3XOkPxWB8PFCOOTAxOzRndKbYOOKbjS50lb9hkk1Iuj1mDDZJLOR9L
	 PvNyEeBiTajwsq+8aM/IefPbMov2FLHzJYpsugLO5a+AoS2zr+KHwUJhfsMSMP6zU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type;
	bh=/8XGqeYuGON4QfFcdprlfl8De80C8imGjCKx2mYhWIg=;
	b=mZOsmJxSkq+/Giy6tlj6sXXGhNfXOX2rKj95Ngf8r0lIIaE1hFhvglqdKEaExixwJY6V
	 oxW7o4k5M9I5PGevtKlh8lu20bdDgAaduKayisf2LPvvTU3BCMwprE5u8a7Rr8qemu31N
	 7Z2gviVmRZ5txx5gFr603lJJF/rcNCcD/asotBP/u2h1AbLtVx/UFCGt1Jxrto4qlDpgQ
	 FLuUUf6QZzO/OrlHGCicERZ9PHXMpFvhQcnENeybB1f6YtNnZph/PZk3uU6ge6zWKwBrB
	 MfOXpzlM0qihQFsD/YT8kgs5h3+W4I6+ZNO6EsvKgEG9hbCqIPPmaTxAiiCV5yCSLLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=GT8xVBaO;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EE2606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51EE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=GT8xVBaO
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so105803985e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796122037; x=1796726837; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8XGqeYuGON4QfFcdprlfl8De80C8imGjCKx2mYhWIg=;
        b=GT8xVBaOgUbx8CmbnVymhH7xiSKuuy7H1KDl9PHC4UT6y08GIf0Vikj7BViIbdaDQI
         0l41yj4A++UrT6VW3GtJge2W3STgh0MwmlDhoyvID3PRan6Mer5n8FIcQfEmeWsoDvsM
         2WtFBgUn6nIlQhxa0pMIxbKkOrk2FP1VVqDS0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122037; x=1796726837;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/8XGqeYuGON4QfFcdprlfl8De80C8imGjCKx2mYhWIg=;
        b=Mz/FL4VlC/PawBvJDQR/3JV+xebvEZLLmkvqbjdD4XE2PiAhZprKVuPzllBXAPJ4F6
         9lxeMaSztFzjGJotF/LZk7RkkcKudy3dec2vBWLwX1ep0t4qUhStP1/MlTSMTJcnrEq8
         wd2SqX8zEMEDsoBTv31oNqxABljCavCummxtk3QciqEnxEJbJKfBH+cIMb5OCYVVCocS
         SkmiIG+EfLF/iHaK0/itacCRXOWdpq+8Vl9xUMtzBVe5KMKckUvcF9Ytyk6YFG/gez9k
         gdIMdji1q0av1KqjBBPKOZw400sJjlNjps5Ske/H+x3iQ+m3bTXpnbTaKSJhfLkCr3oD
         5MJQ==
X-Forwarded-Encrypted: i=1; AL+hErHfI+loV0eOl+5GY5+A5h8Y7UOqgZuTEMEYPsZod1gkaidPKkOPidggQ7OdEqDxK3w4CXVQwvt6xk8qZIWp@vger.kernel.org
X-Gm-Message-State: APuU4Z9gP5r3Xk7uzMKseL0SfLUZ+TUPg9vsZ++eXB3XfxyjhF2bYm6J
	LlPowjz7y1D6DsRmZz82Qi93iatsKOo6B7s7Th0YJJhdMG7dgRjf62g41rpwbXuD4YYJ2UGYnnQ
	ZJBExzrWMSZ7e2C+H70jE6Mldm1okkyx/3G8n0kalD2y4Jg5mk6H+Ysjh+cze
X-Gm-Gg: AZFdTZfwf+owh3y2hfchAe6WYgt+mPOkKKAehqeTnFLTs6PEw3PkTthM99hBTT3W2EF
	H+SPkfM3bekwBhaMuiDjAsZfkP0PC0nz6q3P1pt3VwhxFpjjB2nqKLQ9828lpFOYNCbssOrlxi7
	IMScIA8kmqpAGmsCdyMSaSxlpHi9hOEV1VJuJBwt+86McfrC2k97GJmje6M3bN6w2bXBIpBTJA4
	kms+eDEIgLhHva5VQNWMuLHxDkWKagmLRGXTw51Q1M6CtzRZK3W1yuYKQzZMmsRvrOexUvWv+2Q
	T2lT0hzJ3ir1VMDi7s601dWwyS1Os7btk/jf6MhM0TaBdYPr7wXt1n2zaCn1uU8ydrFj6U2gWfu
	aXvJ/NV2dGYV7lLPGugrQomujzYzpC6D4J7/YK3fEc17xoFuah9yLgH8iw0NBnrE5Ra/NefKjwP
	KhRGjipKmvJ6ieDbzxcuqNnt0Qj3hxynroPcye11X/fgCQD5fEnWTNfE4qH1IGH5NuSU5GtgrJB
	P0nNprA4JBtkWfAMo06l+CmvsBwvtCZ8aRKQ0X1EG9fgJDNVu0JiweRc366I8C28nmYklzSk04k
	j/YaqSDZR5j++a7IjPRmw5rYFTmPtfKTPkYAesSgpylAewq4wMwqv5jdrbwp+NA=
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr683042695e9.27.1796122036682;
        Tue, 01 Dec 2026 02:47:16 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm921943265e9.1.2026.12.01.02.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:47:16 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] soundwire: qcom: skip DPn_BLOCK_CTRL_1 for ports without a word length
Date: Tue,  1 Dec 2026 11:47:14 +0100
Message-ID: <20261201104714.142340-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

qcom_swrm_compute_params() fills a port's port_params only when the DT
gives that port a word length (qcom,ports-word-length != 0xff). For the
other ports port_params stays zeroed, yet qcom_swrm_port_params() still
writes bps - 1 = 0xffffffff to SWRM_DPn_BLOCK_CTRL_1(offset, 0), which
is not a data port register.

Since commit 55207a5b6959 ("soundwire: qcom: add multi-master support")
the port lookup warns on port 0, so on QCM2290 (agatti.dtsi leaves some
RX ports and all TX ports at 0xff) every boot now shows:

  WARNING: drivers/soundwire/qcom.c:1174 at qcom_swrm_port_target+0x68/0x78 [soundwire_qcom]
  ...
   qcom_swrm_port_target+0x68/0x78 [soundwire_qcom] (P)
   sdw_program_params+0x334/0x804 [soundwire_bus]
   sdw_prepare_stream+0x128/0x304 [soundwire_bus]

Skip the write when the port params were not filled in. Such ports keep
the block control value they reset with, as they effectively did before.

Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/soundwire/qcom.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..aacbd9e86fd0 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1209,6 +1209,10 @@ static int qcom_swrm_port_params(struct sdw_bus *bus,
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
 	u32 offset = ctrl->reg_layout[SWRM_OFFSET_DP_BLOCK_CTRL_1];
 
+	/* Not filled in by qcom_swrm_compute_params(): no word length in DT */
+	if (!p_params->num)
+		return 0;
+
 	return qcom_swrm_port_reg_write(ctrl, p_params->num,
 					SWRM_DPn_BLOCK_CTRL_1(offset, p_params->num),
 					p_params->bps - 1);
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
