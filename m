Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130942;
	b=M7+Q2Xg0pEn5nbJwNnuqgCy11k+6RLHp0Dz+boHwjuIGFCgZr5klbD1Ge7XXDlfcPvIT
	 jz7mmzKto4qlyEKeFkYw6IqWPc6u37Vs0k4x4PJd1UigjBsXcn9oh7wef0QT7eHaXxgo2
	 pN2wTZU7MXKqTd17hrMOTMY9dtdNGfImbJOG+lXiSAxb/vzkSvDdOWHuXdkh2y8jNRY/Y
	 5OoMq6Pu6qyln4ejIcOCQpJO8BIdk/yC+UK7WWeKm0qFe+7vtVCyjeedA39hQRMaLN0Zd
	 sA2ANMEJIu0tePFrH2hqJiQ2Bs3i+ZRedqGztMwocJ+mxry+awbFPHh27kvU7qnheOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type;
	bh=QmX3Of03JRWttBxweNHKGlFaFqlvIdU1Yb587b+CW+8=;
	b=EHj/nSYwx7ekmptpxSHE1lObRToMDpx2BkX/5WbqXOLT2X6l0SnQxc1NEsRgVbyV3/ur
	 QagpKVS9E1+03zox7q+D44j8b6WEEDJpdOLNYZ1cPyXq+gnaTOyx1rQ38GlsooJYXQTBs
	 yrNhP0/O0MuDUlOUpNBG2lvlnaNQ+4yUtye/LyHhvQRtyoJHEztqZfxDLBP7EhnNTPx/5
	 dF0/QyvWWqB4s+9gkhrfcPI4lds0Yj4YBfSRO6w20g8s9ofFrFP7TOeS0X00+2zfpwrqt
	 UlsfknWA7cK7iT68/F+VKBA+cEBrHNPCzvj+EKbiHmg+Ofx75aoM27+659rNP90p6+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=bXS1q0DL;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DF5606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DF5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=bXS1q0DL
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so7914689f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130941; x=1796735741; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmX3Of03JRWttBxweNHKGlFaFqlvIdU1Yb587b+CW+8=;
        b=bXS1q0DLmBk5m9DUhhD7C2dz55mg+HpqiuKu6SJYzKm87Ec7TzA/SA//UM3VzwOm6g
         2mgN0hkkA0hZjTs3S9aFYpvwIhPMypcYibpJ7cG2sl/V9tk93dUmaTZVvtc+nda0K9kq
         hZbdJ98NaP7IynArbJSmwr0bw2+Rffaq11guo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130941; x=1796735741;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QmX3Of03JRWttBxweNHKGlFaFqlvIdU1Yb587b+CW+8=;
        b=a2LAmVaLRXT3qF/ZNf6Wk03DXUlRX8tq47ttjHOL3psvFfanrU/Y1xvG+2aUZ/i6ct
         szSSQKhI9PPiHi0SBZYkLh7eYXNNPVmgsUh/7JYQwa8wt+GdCVu846nmTWX1l9mVBwQg
         osK/0zJRwY5IzkCZBNYHlNNorSBEMp8UI2aYDm70rwEYXTI8wiDhE8gFfAXwKpZ2LhyT
         764OeF2/ie15hqolUd0W9tyz1XKnl4e+YuXWNZQvw0+tUBCPhaYy/uMKop4gAeMa3K2z
         8b5mTb6UyaGJa9fKZ8RTlkG+PydHmAtdZJoUn+WJe9eKBE0HMezjAjgMnAfVCrD7P19h
         gCdw==
X-Forwarded-Encrypted: i=1; AL+hErF2MTqX1uf75flDH6GvVFt6MDPh7J0zIhMZgc8iijgcIpk35ZpJxnaE2OeridYgfxmII4H8gncQJuMAkYDJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/51d7eumQfKvRxypLaf7p9eFKUtiLpKEbU3wgXK2B4C5sIenLL
	QpegIy5Iz0FwGdCU1c1nGuTlS35ypQli1ZR/d2VXIxy541uB9X56Vggy/kx1rJBsgFByUSi+UFN
	Q4456abJ5dN+be1ckdYDPrnQV3lc1oueBpIK3URqLyEeoOWhL59OgiHlcGRLA
X-Gm-Gg: AZFdTZdjg/WdiGsQbvNYclamSTd7ChBh4qn9tRmRHExDLQzx6B+ZshDH0vZprSCFZEl
	Dda43vZzQEV/FNywzkJ9a99/KSnutxAMCoGS3cTzGtE+o2RYfGQH6LJiiETXZWWLfYF35WhB7KB
	VQIxalt8T8xKN9Jb4VZEK+esDm4LJabtSF1/pdTCyG6G+g3bEH7A6X88T4ECgGL2nbSmgRfZq//
	BV+3GZMeBQrFY6kfKYmFbSOl6fWtizu9gLRSSMKs2x/oT/wJ7fZQAamdDKsiIg7Qs3+oFvgD9lJ
	Co1CuTVpfgkrwF+oTc1PAio1eeagpbl5dQe8drZzuOvWaxQv76ICFVflQ3FGf24OMJFo+ENLbRI
	eUZMO9l0E7oG5q4gluroMsDSUbRXQHkWhbcbhqxfs6espx5dtIV3TGvG2K7gK/YxShmJttUSb07
	/IUFzdXSv2hS8hSeGcGzGhC8lgWSw0Eze0t3shDIgBPKcN4o+NuFeCHuw9YcxUD5mEfYazFaYWf
	ZMTVHOTasFbg7FcfLVvnjBaA1vEMt92T4QoF7PTyZx2Jw3Cjk04P+k3y8OGaf6ZHaBpVO+7RimZ
	LoVr8jSLhgEXT15YVUtfdHIZlMplRuqShjLBxSkWqZA2BaTsdpmGWKIH9DM36g==
X-Received: by 2002:a05:6000:25c2:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4abb51457e8mr91128409f8f.31.1796130940978;
        Tue, 01 Dec 2026 05:15:40 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm67851503f8f.22.2026.12.01.05.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:15:40 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] soc: qcom: apr: accept packets without payload
Date: Tue,  1 Dec 2026 14:15:36 +0100
Message-ID: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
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

The check added to reject a header larger than the packet also rejects
a packet that is exactly as large as its header. Such packets are
valid: the DSP sends events and command responses that carry no
payload, for example ASM_DATA_EVENT_RENDERED_EOS. They are now dropped
with

  qcom,apr ...apr_audio_svc.-1.-1: APR: Wrong packet size

and the service driver never sees them. On a QRB2210 board this
happens each time a q6asm playback stream is stopped and prepared
again, so the stream never learns that the DSP rendered the last
buffer.

Only a header that does not fit in the packet makes the payload size
negative, so reject that case alone, for APR and GPR.

Fixes: e6f64f9b76d5 ("soc: qcom: apr: Reject packets with header size larger than packet size")
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/soc/qcom/apr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
index 515729374762..55f9b6a4bb76 100644
--- a/drivers/soc/qcom/apr.c
+++ b/drivers/soc/qcom/apr.c
@@ -218,7 +218,7 @@ static int apr_do_rx_callback(struct packet_router *apr, struct apr_rx_buf *abuf
 	}
 
 	if (hdr->pkt_size < APR_HDR_SIZE || hdr->pkt_size != len ||
-	    hdr->pkt_size <= hdr_size) {
+	    hdr->pkt_size < hdr_size) {
 		dev_err(apr->dev, "APR: Wrong packet size\n");
 		return -EINVAL;
 	}
@@ -289,7 +289,7 @@ static int gpr_do_rx_callback(struct packet_router *gpr, struct apr_rx_buf *abuf
 	}
 
 	if (hdr->pkt_size < GPR_PKT_HEADER_BYTE_SIZE || hdr->pkt_size != len ||
-	    hdr->pkt_size <= hdr_size * 4) {
+	    hdr->pkt_size < hdr_size * 4) {
 		dev_err(gpr->dev, "GPR: Wrong packet size\n");
 		return -EINVAL;
 	}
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
