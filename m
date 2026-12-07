Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618515;
	b=ARbQt6tHmjz5MNcL8waKhPTeSZnS6rWgQtdZ1drDyZZ26rpmhyj8FaNUrG3jn5XTgh7F
	 erjtk6xXEEmHVqfdj15lOYO26kSvgXYZ9CzJiO4qkkM0pcOp98m6lI5AFaVJ3IfKsdGPe
	 vYAg/j3VW6JGiR82pbPgsgwfGK/Y4MKnlnGqG4pwM0PMDUerW9jryC1KqHXoqvRP5xQBb
	 Hp9aacL1SUaV514YciVd5QnnRAB4GLZtcWIj94+/B8tHe+M2yiV9VPjwhD7a4mZloyI1U
	 xrepcDyAfwa3hGC3ayi12kIMctT8M818s01EAL+R+qSghC2YYIVUbIWo3OJn2RRmppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
	b=MiabntE4xOzPTdOw1hoAFWu7gjIznRNwpxrTbHOqpguj8IGKQ7tp7QIgP/dRa7zaBroW
	 IZtmcOzrbI+mAr4ZQdRyv5zr2h7KsYITN8vbcajA4Ta+hszmL6tAsyU5bP4uzgpZL00VR
	 DNZ5E3nrC5feol1fQjq+phl2yNIGdB/e1+jc0v0OH0UVC3UCJxY04iTZgnT16lmc0c0dp
	 2UThfDFW/5PoZTBXHCMKGgdXWRkNb7UXNP3q+xs18T2I5sCNI9ZYIH4fxfqzZNyvygucg
	 gRuR+xQM8lN80o++FaAochLKyxJZkXvpGtJysBhCc650KDR/i5o7DanWcguoxDlxYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6AC606BF93
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 04:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6AC606BF93
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746GfM546329
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 04:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iTx4X/HU8pu
	6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=; b=Rn2F4DLHhryb0SjOGB6dojNGAtJ
	jgiRRmVzBse5CXUWc2zSFrflG1z5UepDVIBcXp6lt4GU9tHBZQLd6G9Q1UMb/xCo
	ocIHxeBMTYHy4KsXBRlv1tIFAlSQID+4M4qFQ4yXBQg3DnIsDMx2s5RF3IdQ+akd
	jQ7UGy4LQsGqzJCtPSP0dMCgS5TuHJ6uuPg5IJcJkfkNwYEG9L0yTlqRXYpQFbUI
	OMbsr8xJTO7ppkhLlpUoORXHQdGRKLcMX/KW8yvRFwaejZmz3oNJRRU4lhvC4GJJ
	H8CiSHg1HUxdrl5xzpEnTPyaISGCUN7GZMKFnOhSvwMxPwdehSBAC3Uqwxw==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwhd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:41:52 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8615bdcc5cfso3547479a34.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 20:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618512; x=1797223312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=HQwaw3glIUxxwpeUcN7db8oNn7RskWGiyEvmwTp3cmrtwY+5t3D4TPI82JpuH5Lmfn
         oLB3lflRo0MkHZKlsvs0IlE0Cj6hTPyNl+V6QQ0hUEa/Uzvhy7iUxtK9YlVJwQh7pCkM
         YpsXD325aAD6hAGPImTzEPaelOoTgUyToIOChoJ/aE7knF8Fjrf/3j/4qQZmwQWbQUx7
         SvF+BJKWQqfUH4afbvEsW+2eZKXg9PVSEaq2JZ726EJJJLjFgP2/ORX/srVgaBJH56Xs
         NUp88Fnm+OvQBF3G+9YGSwMlExpkz7GaZMXgilLJv8Nm8t5G0VBrMrJYM7+duKrF1Lly
         yx2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618512; x=1797223312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=uoERDIiw/aVffcN54McTAGpyoY3tH0mtb2Vsc5/lzwV+QVrUi7HTXP5gdU9qb6vFVr
         /BxsSHx/RTQCQchszjD3AJzFF+mZ/KepEQELDcc7d8wLt0ml1VoGAKbzBSaI1QODW+N1
         hmmz6D9x64VfclQBWDHQhkP0EIa5lDLV0Eek0TJP+OIo77Rmn6MN2HwUmW6QFM5CJhex
         6sg3H2Xq59GHQvAJ590jDECfbHcYsngvGucUTvgbhayiMoyTNpw6lVoSr3Q4FRmWn4b+
         Ko7rVmRRc73BwiXoPJNO4wUGh3pwihUzBWIVpjKDhrQ0fpLWmgF+biwIWQzjrHYGPOym
         trLQ==
X-Gm-Message-State: APuU4Z+vBTnTEgBf6/HH5MpAeCVZblXVFDHSVVbdRz0rhnyEDXz0Tvaf
	UWKOMRi32aDwuUhn+PJCYjblbTZ6QuNkN1bIVHCdGexwSankJh4SXR8b0zmyPIEILrhJuLmjBJ9
	QJMdyoF8m9uk3czx4p1iksnFV8NJudVqDXgj2cN9qQtcipicrL4Ig08/hJDtZC2sLC7gU
X-Gm-Gg: AZFdTZfKeT7mxjsA9zZrAxPW9shnDY++er+ArQs/gZ1yhjWx1usCZksxxf8tzB6okGw
	08sicwuKCKfZKHXVAe87MjYbTEHezKdsBiCowd7DkcOdDf89eMY7GzoaVEHL2DzQz7VYyEuaes2
	+4NyI13jceWrKvkSbOyz7pq2+hukdd2uI/kX2NKov7wWLmzi4HlArU5jrbUpQA4591PJ/NPQ6Mf
	QIb3mk97lICCdG7e7/3P+zfDu3MkKLgbMxMHMPSQZ0lzwKiI7PqB9N1fRnVaP1U6NUgzvufmLCo
	GT54/JA/pR4G6DsRCZZF1Pq2xmcWbuMOCanU+nK+/4o9YB5hQZ6IHxveRnZBf/OiraAVQDG+bdV
	DwMQ1qICawKlGjXtsMu18FbpGQTfrHHdvYH9SDPk9gV+QqijiOKbVtaM/9DcLM9bmtRZsyN+55P
	L0dZEDm3x4NB0pU0BBaoJ5zt6DQ8A=
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575693a34.4.1796618512258;
        Sun, 06 Dec 2026 20:41:52 -0800 (PST)
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575684a34.4.1796618511873;
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 5/5] usb: misc: qcom_eud: fix virtual attach/detach event handling
Date: Sun,  6 Dec 2026 20:41:29 -0800
Message-Id: <20261207044129.1730979-6-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-GUID: 2PkBUOlLxJh7ixFdtqhRZYxI08v70jyJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXzX3ldh43Wyaq
 nfY1SIsG6d/rPvVUzGQX6qdYUjsFPDqKWVlg9xJkdTUO32jJmbOGmNbsjrH8axpL8G2BwjdwgI5
 QWqEkzrsFMwjbvJdUHDlde5fzh/ghcDcs+lQYr27w3vm5RJC0fhpwTKKfZ/doC1JNVXlsRvb6Oa
 eeOQENG3qcbJnpSxHuYlL/BKZL9QZIP2UVJf+Z9W1dGfPS03yMkoVcHzeAnfP68xSK7gPSGzwHb
 6yD/v6Q5RNJxfNpAczrh+2XqpvWlneuekiG2uOL3TzQEpiDTAPFHkWKOV/ShhifekeTb1c2kTCG
 MeIyjkJBOnHwFCZDqhQdmAULBYsl/UkDgQ7ch77am1v115g4fLO6aQve2bXgB4a8yBDsC+nlfve
 j1/9k8+68GYbhweMWTy3kdJNJtNe+Fve5BjaJ1AlG0e2b03/DJaHnPlLkYvuGcECBk+x8cK+a2O
 en4lbc3I9o9XLCkE3+Q==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b163910 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=dOwNoGVJVf10FbPJOZQA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-ORIG-GUID: 2PkBUOlLxJh7ixFdtqhRZYxI08v70jyJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX2Dmj12eaRVeY
 bq+Wtnn9ePwpkuh73x66baXOLyyg3ni4sanNuzpkNf2iq9B5A1Cmau7g5G1nxYGax0EVSqXbSpu
 DltrG2u6y3ZCxDKDN+2xNQP/Axl8GCE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070010

EUD provides virtual USB attach/detach events to simulate cable
plug/unplug while maintaining the physical debug connection. However,
the current implementation incorrectly sets the USB role to HOST on
virtual detach, which doesn't represent the disconnected state.

Fix the virtual detach handling by setting the USB role to NONE
instead of HOST, correctly representing the disconnected state.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index 2e2cf8b48464..b0aa55584fe9 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -333,10 +333,26 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	path = chip->paths[chip->port_idx];
 
 	if (chip->enabled && path->curr_role == USB_ROLE_DEVICE) {
+		/*
+		 * EUD virtual attach/detach event handling for low power debugging:
+		 *
+		 * When EUD is enabled in debug mode, the device remains physically
+		 * connected to the PC throughout the debug session, keeping the USB
+		 * controller active. This prevents testing of low power scenarios that
+		 * require USB disconnection.
+		 *
+		 * EUD solves this by providing virtual USB attach/detach events while
+		 * maintaining the physical connection. These events are triggered from
+		 * the Host PC via the enumerated EUD control interface and delivered
+		 * to the EUD driver as interrupts.
+		 *
+		 * These notifications are forwarded to the USB controller through role
+		 * switch framework.
+		 */
 		if (chip->usb_attached)
 			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
 		else
-			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_NONE);
 		if (ret)
 			dev_err(chip->dev, "failed to set role switch\n");
 	}
-- 
2.34.1

