Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041949;
	b=JgzB4eZl25EuvA3yVx83aR9Rpc1Yial0hdf6XPc7mT/Xnd0/urk3W5cccs4+oo3NcFOT
	 tcFOvssZPqjgqHHBsHGOHmWQbQJoWLvZpddPC8ZyHJyYvNcmKpqs5oI9S/2ba3C1/p8RI
	 bOueqkV1gLp1+fXo4usdqeAFwUxD+Ble/6UgdrKmSlBnJIjW6o1hyPiDksKzU/nYRtsAI
	 cRed55VF/CQJoVtZHLT9qQiq7RQbEmyU6kcUbm1OWM1Fp8LlrGUogE/pcLbua9fZ6cv+h
	 JSDWzcLgrw/jZuGP7foivBHWzhC7IuwjTChmeNt+S83UWHUkInSW/Y0bivzZE01HD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
	b=GBU6tUAsiN/5lYTwllRWraSsOY8kmtQJ6qpzbGLs43zIDsJnBU6kfeDdl6M6WiL1RRMf
	 hOTjmjUcm58hG2d4jBrjNFxPRBGW0mVpBSsod1vZPRh8KeqhFtRLJyVQurIfXpavdjl2e
	 dRHw+/rgo29mNQaS38mz43xx2aRjRYZSxYrrM7Ix7yRVT1x/Bn7TplV8M2UiecCBtZkra
	 GxFfDWkgldS0m7ZjrWSzptpDyP6UHHFsXhYdpzj0NI5kVl1aUj5MKib/buFDqr++V1Mch
	 G4xGl9lzVSjuj7TRLwUw8V/B+2gNUdJ6zL9Zla+lHNVyGLuy5mUAPf6FHMehN/A16XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W/vXeG/Z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avCwfx1t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E242606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E242606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W/vXeG/Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avCwfx1t
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VBJ7367327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hkPe2Mi6MZfTGx+vOuVENe
	nu+uV4+LNzgh4wbvxxtm8=; b=W/vXeG/ZsmXkbu7ZDQBpY1buBMeDwxltzvAETo
	DNxNxqjHQh6ZG4bOFGaz4uulA9G+nFEgq5OTGwyyyoMMScam6rWAvpIMn/9e+aTa
	7rGf2tw8W5UCUFA2477bf0xNPlJHa5OBJT/albOkm29Ei06wTJ8f+78V7AVk9QtO
	Oods2G0Uk3VFbxJ7/59EdjXsWnwcwGv7EJjosdf2+FKeLfUfw+Za84tiVJT7vxjk
	DlV45E0b5lptXVY4OZnBjYFpcs9xEJcOQdAyaRk2SpmN5sPkN7GY+EBfbEra5h/n
	iBFlXTilwyxcG4bIhRMTjjg02YFzPO1LXxNjrwBQxWmIEV2w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1t3xf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:27 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ece7e4af28so7348460e0c.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041946; x=1796646746; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
        b=avCwfx1tKCGt7SeyKA+plZGmrNFdpBiKxPBU+z9zdTGd5k5nSl/LFUq7IpKaZYWSJg
         phHVd+2a3rA8EVk9aY+C4YArRfgRO2X4xcC/7lylbKusewKbI3dhpfLBmhMepMp1LRnf
         DiuKnilI6Twzcp0c5Wee6HDDpEJxKthPCoO6LDowZQsv1TtPrg6Gy9681dsigehHM9Tt
         RBTeRwULbyjek8XkbgUkENM4n7x+j9oKVzxhYEPZjSjEpX3ZxxKQ8OQBzW/3xj2a9RIK
         8blEikkA3CUFp0D3Qk3wVmKoZt5AOmSnTj5ldvWT1rkdI8U8ifPLbfRr5KzVy8xEm2Ok
         w8KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041946; x=1796646746;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hkPe2Mi6MZfTGx+vOuVENenu+uV4+LNzgh4wbvxxtm8=;
        b=i7BNewmxBLdYYXMilkw6GJDUWWqr9VFDFB+iSx3HeiKEl6xULKx3GXbL9y0x4q8fk1
         VfnwATWuFP3fvzM6W/b6F5pDbt16p1wScdVfPjqJhYW8jAS8XPlcu0VK1LqatynJMPb2
         xT/PJ7O958sPQwarDLG6dr5M4b6fz9UhoGDy+/hSSZCCIEnqtnAA6EQPpEEPe9tTAd7z
         UFUS//D8YTB3GI84mX7b7YfkDm94fncxmzwda9f7XeMcRw5i/Qzb48xylEtYJ3fakwPx
         D2n2kmESSWOTbcv9LS/NXO9vaxaSxCPvB2hvB28/N2kA/9fuk+agIBWHCUmDF6vWjG0w
         9mGQ==
X-Forwarded-Encrypted: i=1; AL+hErH2A0Y7wSf8AT2TWU8rl36jLekPLN08JjSqZQhNkWyX6o+DU+rlQdBkLMA7vA2TiioE575J8R3DKsrGbFRz@vger.kernel.org
X-Gm-Message-State: APuU4Z93uXDDHrJjzM2xrfCI8LoDxhNDq/2v7M3RsHiFwhDJjg3cHIpC
	AAS9RHNEpwMKTe61tKs8v1O5329rJHunvLQtQRbqNJcmzOIUJh5opGuxvs5cfkX3bGKF8Xlalt9
	RQf1jrFQ9522AGLla+CitjG4F3MhwBtPW5OSPuVnPj1okFyLjzX9Ijzjs5OCpEJu/SIe6
X-Gm-Gg: AZFdTZfqhgWkUi7uDoKoksxhbDHXMtuNFrzh1RURG9UeCM7ZgaEubJ5FIetLTpYyaKr
	gdiVTm1pcZAUABg3tXWQqRy3kInmIptdVpAXlGr/ClUcVvwJK2moyDT2IYF63bEZEmu9GlSavpV
	vHv15jl8lz1H6lu8KaF8ll+tdaHbGtfRT7yC7tJu/k6qDwy6OzqaRoTJrdGlEZgnrFlTF/bJfkj
	MmVehZcNlC1ZeqJY/vEOvV9eRvK/QyXCy32XdJXiQEN0OC7yrM7fOZ5NJv80u27vMFb8BB5MbY/
	oBJxBJLW/+XxzaMUUUH5MVDHlWB2+rqvTeJmRKlrtcdK2cKigyBqpzwIXWONyp2KegxkGYFdJ0I
	HujPlhIh1FTrIUIr+3pudZNxnoMOibOtdMGxS0KSnkGTvTvGF5NBOMftIUV28FGVa/I1Xqvdn+V
	w3q2r+I3XTr24ThvuF4h6sWu7RKtGqQupq8atOGX6NLPgstuj7yVCWeioWDBegHFBJUlY3OOcWn
	x2oGwm0s+kHIrlTGxuRIWhHoYWW
X-Received: by 2002:a05:6122:3c41:b0:5e9:176f:a548 with SMTP id 71dfb90a1353d-5ee8ad10eedmr20689305e0c.0.1796041946378;
        Mon, 30 Nov 2026 04:32:26 -0800 (PST)
X-Received: by 2002:a05:6122:3c41:b0:5e9:176f:a548 with SMTP id 71dfb90a1353d-5ee8ad10eedmr20689247e0c.0.1796041945855;
        Mon, 30 Nov 2026 04:32:25 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:25 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH 0/2] i2c: qcom-cci: Two runtime PM fixes
Date: Mon, 30 Nov 2026 13:32:23 +0100
Message-Id: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANdsDWsC/x3LTQqAIBBA4avErBvwJyW6SrQIHWsWmShEIN49a
 fnxeBUKZaYCy1Ah08OF79ghxwHcuceDkH03KKGslFqgc4w5XRj4pYKzm6wKQRsjPfQnZfpDX9a
 ttQ9ceUy3XwAAAA==
X-Change-ID: 20261130-cci-rpm-fixes-8c462ff3551d
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d6cdb cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=whGlhlPgaIFAImetTSYA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: zkgHHNcsbfJuxq835P8vkKCkArSxjfrs
X-Proofpoint-GUID: zkgHHNcsbfJuxq835P8vkKCkArSxjfrs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXwTwtVz3YlugH
 uPDBkI+R8rtFIrU5YJvgTALVmJJeoiur7YCi4fz9RFBroA8KRmGJuRbWKId62uG09PiIrJcND2V
 3N2zPPF2fIwh0zSqJHXlND6aM7PTWR+ApFSJdxb/82WRAQD13oItX/K5+EoEWd0RjKxUIyzM67n
 dzJgwMFbOCVpv6bNppCv88oisnsFGqodA7g5yxbUk0rogqeJ9Uu2ef5yMIFzObedapaGO4qUpSW
 /IsIq6FaWMj4lebIlhzKeLFq/D9Yqp40FQsN+Oe+EtlvOzyjskockws4w1iTUmGxiMgp7qKYFHJ
 7YV6w4PERnn3OF88ojtQxay7UI3gNY6He1GLiYpjE/TymLvKkuyurBYP6BUL1+TJMP/eGDDnjMG
 JxDVrUt1vtFA9nxexGUy0p/ajWWzhmYXlgwllmuRJAPdhjn5qSyN34w++aThexY6GIG1ziDK92X
 Ygj6L415FIE/jY5r9KQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXzc95OuQ5rVug
 PiBzbhQTa3EecjszLx21dI27vHRJkp6rNww5xzmF9/PRjeMaPWy6MzOAi+4l6MKlGcGUtsn2CkM
 NYJLXqx+yXHxHni/S5lthumZwpj0ztc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

Two unrelated runtime PM issues fixes in CCI driver:

The first one makes cci_remove() hold a runtime PM reference across the
master halt sequence. The driver core drops its own reference before
calling remove(), so the halt request was written with the CCI clocks
gated and the completion simply timed out.

The second one drops the now bogus clk disabling on the probe error
path, which since the devm_pm_runtime_set_active_enabled() conversion is
already taken care of by the runtime PM devres cleanup.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Loic Poulain (2):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Do not disable the clocks twice on the probe error path

 drivers/i2c/busses/i2c-qcom-cci.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)
---
base-commit: 52ef84e575b0a2c6a51fd34039518ef0edfe2a54
change-id: 20261130-cci-rpm-fixes-8c462ff3551d

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

