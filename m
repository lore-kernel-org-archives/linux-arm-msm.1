Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970898;
	b=NyVvk1COMHBDXY0QWtD9cHRZKhRrscfn+uqkd7bxiAuNYZvNkVKjddGwhyMM/Dyc7s1k
	 LbYr3zKNn79yciFnJ/m/sjcUQvo2X7RCM7Qf3gfol8xP46IMtophcEuMPG5Curwxi9zV9
	 T72+3sYaJgJGgrD3/AWetTmSvgVkq27qQZBQzKMCEvG8ODYInmUxSRU0tYVh6beh/uHQW
	 zrwIOxVySLqshqQscYagW9UFnleJIUJPxpo9VaaoAYD3EvuhV6Jlbv2T07jrn3YKDPRzw
	 6abg+3DGwX5GMMi117+tYNLfZ3WJk4mo++q08PiE1oR5+kNP/OyhkdDFXvmapr2GXig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
	b=UBhezBx5wz63pEQtfuJjvxf3eo2CyTrcjswHA57Vo4sJhfEtIa54Vaww202B7gtn5hXl
	 pJYXnesTWIeiERjS8D8HFTEPe2A2AeXtcNss0+LyItS2yjNjTriMfxDHMLiui8sCngzpo
	 opCRprps3o/LeG46q92wWnOCIljJRdJTZxD6YFymjuyeP29uaoM6TLGsF9IcaTfphvQZF
	 mh2prWcC0PQR5fw3SUA3UJvn62RYkQI06w2HKe9TWYgyRhmdXe2m86zbkb+0Fa5GKA/1p
	 IijN+T+W67gDc+TH1F8jfP5yieNfFOh/De6YHoEugHETEFPQAy13JUIy6O40TVaf9iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nYeCC/qX";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678A2606A687
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678A2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYeCC/qX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uMG3368715
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=; b=nYeCC/qXODwKS/Hw
	tyJmQrHWWoiGvJRqnyV7K+JfCQ0TdFKp20lCPRSmXtCLnKVk+LpXNULDrNBOncpu
	58KhL6RR0qfs3K9P6MoMP2RSFKAfrUA0dPSgVDmcZgVl9CLfui0vjLomTzJM1xAr
	CjxrVsKwdOkJWOaP1MP+Nr0Lzx36BW95k+KpFTV9FTW1yP4sG9B82pLBx8xMIXJ0
	M9KLBRZbZ/EsW3U9Yn55cb4BniEfgiYW6GauxwrmtwCwALoNQV/7k8LoccPreoKJ
	Epg1kX3rb7z3i2+0Itoi6UVsoPcQBA0ca7MsNwlRj3j7JOEmFgSy25Yl58R/w1Gg
	gHsRNQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp96e5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso536281a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970896; x=1797575696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=hBn8zWD+WgQXZqnzEZplq/WRcUR1GqjQ2PCy9VIbrG+O33h7lBP6y5Ej6Nzy6hzIkv
         +/Lbzm9xRyT0pNI0x/HvbvBcivfSQT3p7ZstVN9L5iXUn53/sMMkG0I18s7/w+MIVxnQ
         nnQN11TrK8L3JiAw/8Uk1oH/HUioAcLcT+/u1mFwsOPYKyW8NV/g364AVU+y0W1kTQBp
         Ff1HXjbVkQaihJFoqkLRiqso+sCUt53Hql6NDsExO+u2qlM6HmDk+kLByQtE/OVTAhBr
         Ou4ztFEiqwntKFZBZVMa75bQexJW3MOYfV0yixAotXU5LuIoEBewYy5v9fuv2XCb3Aj1
         vdgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970896; x=1797575696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=nnbOL6q3/qq1L6mIiLUsJhtDsbCxRuDYC9nG7zbaPW1cWUrGjrSuIXxVPcVDwbWOyR
         9wnuOsvoitJXA2hbLfYlDG5QnP9mM7njA+J8rXmA8pmvuW17/NrlfzYBG15J9xiQa9Zf
         wFsNgsqUzFpvYkk53M8ng3Ygxq6OQNSmXzlozve36TwQaZT4/YF/Aabg08K5Cte58XuU
         ApHzLrHL1EQrg8ys+j+N1BaVHOUWaTBSh3xngAsDL4ao3yqlF4q2Vlkkm66K6xPL9kDZ
         uYDu5/ncduyUprxeG0FuYx/JOlfFZHfJLb/VER8I4/cJUzg+T0XxvMvZklfrkwQMSXe3
         jHuQ==
X-Gm-Message-State: AB4q+uHNSNWpOv41xNsaEEk5HDygWwoXq3NCAMfGa1N8Q/vBzJiZEI0D
	zIgoA+ED40UR7P8bs2+0HqsgyvEAEepQUkhEvXfM0otg+5ozEo2y/woTfQvgkubVdLYvkW/yFZb
	lIdFgJ7DuBjrnFfTRAGqn0N2ApwBBak8K7N/m1AikKDo/gbt4a8/kQwfNA8bITKDXbiXL
X-Gm-Gg: AZFdTZcSBm7RicOakynEY+7D1G07G2QCPqN1L/sFMAQX3RO+UWlh35FxEpu7+HTjzm9
	Jtj7Zv3qLY4qT900wmcCJFtR1qXdk5dVX3bhJ5xo47OeMTKkxgk0hXxsrV3A4nvlJzoUa8jBUio
	D3DMvWMVm0+22ctd0OZ51nm+GMByP0raMWMb2WJz9q95tk99yDCx4t24sgLPX1UdRQe0XEtQGNu
	kqecN5UGT3wfOwARyJJIRNgPsyWDX3yLfII+0LZB22a0O5kf/aiEBRxHWWGwE1zgg26iH8gpzTe
	Ym0R1Up+j0JaksJccB68tbHW4Uo48jrsv1cCFQJEEO9VkKtl4lHkFYFrxzwlxr17YJXcswLorkW
	SNW64grsGgqC9siRYGwZKrZxo10FvLaOaE2q7wRps3C7LGdx357T+niZl/bsFKk4p0ZvhS3ij3y
	V191kSalus1I3nrjyi97nTkY8D
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434408a91.8.1796970896106;
        Thu, 10 Dec 2026 22:34:56 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434368a91.8.1796970895443;
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:47 -0800
Subject: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=1815;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=YMWRIDXyPBG1SSZb3nKSx8QJ5tuY7K+AmXfS57hQb9Y=;
 b=a/1UxpLl5sB2eQC8JpbUEG0b4xpRAoC/rRtJb6JnAqTNHF03zvbeyqu6Nmgwn8EY4t2wr5+Wi
 4KCns0fma02DT96esGlN4Fv+nQrRrd54wcvtD4X1U/DxibB4wl4Tq6o
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX9tCUUsnoLNMX
 yBwqjly14a8aiQ7mbmsRjALJVsbicuYRW20UcPvZv2mzTKCfurMMGMELRfbfjQUPg8RCcFMPsx1
 cAtjstRap2jNsAsjKzBocj6CZAAPn+w=
X-Proofpoint-GUID: jtHU_9PXU_p8a1A4a8AUKnZjPNAk7UGN
X-Proofpoint-ORIG-GUID: jtHU_9PXU_p8a1A4a8AUKnZjPNAk7UGN
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1b9991 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX2Ody4fwXJ38A
 ekqEM+jAWro21OBA7o9zbDFTbFB3/Z1aZFgzm9FbdBCm+WrAL/0PP1AmPgBbafUtFRBdE9dFMID
 BKd6caeRKlL35DNBgHYIwEGXe13fVj5sT/aODL9vFxYyDVCSE+/vZu++cypFKz+2Cgclsjs4jfX
 MtNYIQrqDMpbOlMBmk1mstLOmkGkR5PAvUE1uI6wTw3oM5Y77fIIuyPkiPgeBZluByRzwhdvysD
 tvorayHoaBIf+0SuxAkSmZXNHRLL/E95ZqhFarEidMEF3TM+iIIoIQQX7WJrG5p3vsqvTzQVz87
 vXh7UKJgDw7TqskS4s6FEAX3Epfl5ZM4xrZPUfrloHS1367byrUVfGQuxs05RwI0pEAYsGcLdvt
 tpKymOJ9i2SV1K/oFMcatxq3Rrxskz0jtsvKOD5lRKrLS+Z6qwFrN81Ich554zT9bhIS1scPrv5
 olB2rvkUov6WW3QEpqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

A 2-step palindrome pattern is compressed by the "ping pong" detection
to a single LUT entry, so the high and low indices of its allocation
are identical. lpg_lut_free() treats identical indices as an
unallocated range and skips clearing the bitmap, so the LUT entry is
leaked. A single-entry LUT range is also something the hardware must
not be programmed with, which is why patterns of length 1 are
rejected up front.

Avoid ping-pong compression for 2-step patterns, so a LUT allocation
never ends up as a single entry.

Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f221..653391c6f893 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1042,8 +1042,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * "low pause" and "high pause" with a dedicated SDAM LUT.
 	 */
 
-	/* Detect palindromes and use "ping pong" to reduce LUT usage */
-	if (lpg->lut_base) {
+	/*
+	 * Detect palindromes and use "ping pong" to reduce LUT usage. Skip
+	 * 2-step patterns, as compressing them would leave a single LUT entry,
+	 * which the hardware doesn't handle (see the length check above) and
+	 * which can't be told apart from an unallocated range when freeing.
+	 */
+	if (lpg->lut_base && len > 2) {
 		for (i = 0; i < len / 2; i++) {
 			brightness_a = pattern[i].brightness;
 			brightness_b = pattern[len - i - 1].brightness;

-- 
2.43.0

