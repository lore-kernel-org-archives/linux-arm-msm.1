Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908758;
	b=NBoSSbDE1VJcZPlnDcnNSkcJQe/OoL9oO5Y3uhVWTbpSVyqeFUMSKBxbw2kRnX17r0aO
	 jOsGzhRvt2FzuqUSh2SWN7/8/OyG+qexdwqjsWBwKJDkQK+MuAEeqPvjEiJ9OKoz9bYdn
	 VU0Vquiods0jCdQ7W1YkKSxArj9hLUeMC5tlvP1YE0nwhM3QUHCHirZ6abAlC+dNFmx5f
	 kkW/vc5J2uaX/UyhNz2ZKZuXtDx7dNTUE9sh9tcBw0Rl6NtHe/6Nic4GM2vzvDay3Fwr2
	 a4ExiJTlohq8z+0GGi+KbQ5zNO4zbDeIYIKeQmFBcixrOxX9pC7OKhknI0xD3d3C05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=;
	b=tLMr1yeOyXa26D4fmpkq4cjhyZgEX5dO5YY9MomFcYkLMHPNkT8ITmxjOsyHGbdevAZT
	 K2VZUa4sjBOgysJIssXbBDFAc3Lp9wWH28EdSI92pYIyg2NoQ7pp5wE4CXrwofp0hB7l1
	 sDl8jah4wXjAPVNnfisDJ0ETF/SoKKyO7FBEnUwCRDB57MER3wL98c3TxTnbIVYZ9bjT/
	 227Fw+sqbOyIT3yE5qAsPAUo9kFpBjQhZmJFqyoqnAzWVs96TqD5YpAjRL3Q+7FzDYywv
	 F1+lbEKYpU1j56wpZVmUoHZrSCDftIqYOJal4NM624xtJND9lK52GbpI+z7OKUupqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtESsFMb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVyw+MZo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2183B606A6AA
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2183B606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtESsFMb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVyw+MZo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0lL6l2822137
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=; b=FtESsFMbC377do6W
	1B2zCWGNKJChq3u01BMRKO9QQVOG+O7npwIRFszMxjshccXhI2aWHURH6h/QrYuL
	6MTYWlftNh0Ixj/pnlSmYX+8YG4ntg58VFw2BbKz3rebZ8y3iVpMK+IzcNI+zTYd
	C5aDJWXU8OA5kOfQDnPN2fR/etd36wsSddeGIwuwHTY6zO9rwYBb2+AgpS2+NT8w
	D6EJRBRoCujFWRZATz12bZsd4+R/sIiDkllUN/yt18tJNClXo/jXMWhJi51ErkSr
	3byV73Tk070Qmhybm5DH6EW5HB4RBl2Ljl1KihhzFiJwiNV/+haIimDhiNrQ7VJE
	onHPzg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rm00e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9541f7a9888so43278485a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908756; x=1798513556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=;
        b=FVyw+MZowzHoxdxAWKR5j9671/o8+nVS3yRtSViieJ/Qr5oPdD9OGxbX3Jwi4QY513
         rNIfMhziWPbyZYW6yvcRMRlm8pk6PAZqQbFbLTzMLjLOfiwoK2BV7+yePEcZWcUZv3Vc
         0wEFIn169hVts9ka8hX9i0CJeIX/ncLfwHCMayJxiGylGMmpENGJ1/OdJO8ffQ3NtSmT
         tpXHn3/bfwVxGNfMtAJPyLc1ggijTtBp4PAHajq0axlcyICPcs+91c2CuxxL4nhgYNxa
         kMS4C4gmshgB6QZeNcqBA4fOXcrCAO4EofKKjEQdoxpXOshPiN5dqPeYmEAcH1vF/nws
         GAhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908756; x=1798513556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAChfatXGib3m63QO59GmA5Xs4GPGNWnUz4oquONKME=;
        b=O6D0q+JyAArmf6/crmytkqDneSqZQQoLWmtxgqhwBmvpDCKFv26o/aWVYMp2hdpxuB
         EEyKQRKiQfChRM1K1JOm8g8ba21tzTEjRL1Gvejwys+/OFwhdm7F+u1/5vTC7cMtZgde
         QoSoCrKiT+9oTZ84pIeEsvQgRdLynSC7L1CbIi2Wj1x65VmDA2FfuyQMw1TAmRSCDp+S
         spzV5JtB6ONFj7R6TnUPjAGV4mCXatL7CATjm2glSovNe2yCkYeYhu4zYDNN7KzRwywo
         oUn1wrYDpJSZdtvKLnLNzJtgdp/I4iyQYcigR4bRJyOgnvPLt2DCnJCio8kQ/r7kAcGq
         VZcw==
X-Forwarded-Encrypted: i=1; AL+hErH44E+IevP7uEGLESpIFzgIZfLmwjNmmcfsR+k2dJYbV/Y+hQX/Zht2HYuWnH+gp1gERCIzDZtq0etzAdOA@vger.kernel.org
X-Gm-Message-State: AB4q+uFstSGZC7PIEfrTZMugYDGnOa6Gy97FzTM4xpDR5M8MoUz2HA8m
	FhcSuY0gG3F7cnJ9pgz6cz/oABwfPTQFShrreYcN7cOvbfbr4D85MQ5svJuV21D12gFZwAGJbw2
	hcgZKLYcaGB3H6KBwsG2Phd1c5uVpxWASu1QauTDqUz7PT3dctaRBq5wEgj9NsDJN+wK2
X-Gm-Gg: AZFdTZfjxAdzPaiQRzJN+d5vlnrZnBUZ3DntpsAmuFDS9DWPNLqvrH8cu1pGu7jZvkA
	/2j07nZA2txqsWEAoEffY0rop74ro5gjJjosg7RbA1G4oYHh0254ji+545Sav6Cpxv8+1YJBZOh
	XP+y0vJzaqwCUSWIKV2igsmiF+o0vYQzau/6jiBQ3NBUe2ZZo4D0PFHmQAAURr3dAJCTrMOgTVl
	Ttj8txodR3qwUQUph7zlmt2YkMy/ZuUFwhRIEUV3ETpccKbkxU1b3UE+2JZYIEJa8WdYCuaq0w5
	Tp/EWQRWPZxLiXEQt/VL5stHKBeKOyyEGNzWe4P+H8iDWiNxiNL9rmNmFfECJFWghEfc3L0cQid
	5M6DDkBLuxqxg9fDNd9e5B8VQeWqOkbuWxMyJTOiztUVqNF+vkA+dcV62/VV/a4+rh+n42TkdP6
	P/VFIRQ3InfaHIclpAz0m88ln0dIAOD/L6M9DR+Q5LSr/LHdaHIWcWNQXTgUddvMTnGWVlujYD
X-Received: by 2002:a05:620a:4084:b0:954:778b:dbb8 with SMTP id af79cd13be357-9562e5cf5f9mr97545585a.62.1797908756205;
        Mon, 21 Dec 2026 19:05:56 -0800 (PST)
X-Received: by 2002:a05:620a:4084:b0:954:778b:dbb8 with SMTP id af79cd13be357-9562e5cf5f9mr97541485a.62.1797908755621;
        Mon, 21 Dec 2026 19:05:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:35 +0200
Subject: [PATCH v2 3/7] media: venus: vdec: track the OPB size per HFI
 buffer type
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
Message-Id: <20261222-venus-8996-v2-3-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2721;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2XuBdxjEVQDllDGz/HsRpfAiPdS31f3hYTMZvnzl5Lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekDb/Q44MZtiVyxWZou016l5B8Gx00z3P5Am
 9WmuYys5b2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpAwAKCRCLPIo+Aiko
 1QoeB/9VfQvaB9yXXSs5muq7M94DO92JgCxWiJME0BKAtF6P2pPgR3eur0HecSLbjPSUYjovCq0
 ZyfBE3xElO6HNUYvh9UsXyrcp0eFSfXyqP602xlUm7OzoWi6sHBy4JdAa8RLWy5q4umLDTe+dvg
 zCgR9z1MqqXBAlnpmAWAiUX1k8ph8YrPoUhEk19QHjWjgPYge3+0oS4TtbeOh09USGlCg70TGIa
 ILG5bFamJ024GRcl7HCpOkrbZ9Aeo2ZOXZqfpnQkBKOYEc9qAQ/OossYAG7HzH74RZVagIGyAEi
 nsX03LD5fVYuk8KkTmKFjIb7LvkEwhJ5FPLz7hT6/vUSaD5G
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX52lzuJMl2IWz
 jBbZ7V7vA1+9H5I7Cknwbd2KswiSkGDS8PPWF5W7BoHlVjLgWYW+TDy/TIghJQABPm0N9RBdoHE
 N8Ljr0onn+IAa8GabYERUoLLWNq6CH5xBaxjAy+w8XYqDk0lA9dRt+1w1qareFUP67M2gooJ+hi
 y6lkDTiB03phxHnIBZbIhKYu96pREQ3w8nGy9fflijvAMpJj7AtqD+3INPfmILJmB6vEFQS4MCe
 0HPBu+TYI0mE7dWkeZmlRpSNst5uWaRw6g1S9M+ecX1xPv6/oPD5zYtyffuggoc5YRZZ2JH4hAU
 QZSgTTb1wyPT6Tlg4jfvCCJXyV+xkmIVTTw8zJpVyVcaW+AvA83aCRZ3nMPHXNcQ1pJJCU38iL1
 pbcumfRlicmAeq8EbECvw9r0sQ4jy3a5KsXx3eh+V3CxFLWX9y18Ar2Wm0rJzVlw5C8NbMJDjCF
 2VoK1twlhbWFwEjPORg==
X-Proofpoint-GUID: pNEaYsZoSdvIuxZ2E8fqnBfkrYepkLh9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX0XTuNQnQekhs
 zC2HQqP/mh9ubYUTClRFzAxeB/7+1EclFlBhTYqv98sIBCytRLfYHxoSyqCSXUvXdf+kWFJM7iI
 geL8eYWIiUPSUSzqkdTuL54DmyX8224=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b29e915 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=o0UZF9YD7MhAr3eeQVEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: pNEaYsZoSdvIuxZ2E8fqnBfkrYepkLh9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220009

Decoding a VP9 stream that changes resolution mid-stream fails as soon as
the resolution shrinks: every VIDIOC_QBUF on the CAPTURE queue returns
-EINVAL, GStreamer gives up with "Failed to allocate required memory" and
the stream stops.

The CAPTURE queue exposes the output picture buffer (OPB).  Which HFI
buffer carries the OPB depends on whether the decoder runs in multi-stream
mode: with a UBWC DPB the OPB is HFI_BUFFER_OUTPUT2 and the DPB is
HFI_BUFFER_OUTPUT, otherwise the OPB is HFI_BUFFER_OUTPUT.
venus_helper_get_opb_size() follows inst->opb_buftype and returns
inst->output2_buf_size or inst->output_buf_size accordingly, and
venus_helper_vb2_buf_prepare() rejects every CAPTURE buffer smaller than
the value it returns.

vdec_queue_setup() however always stored the size computed for the new
resolution in inst->output_buf_size.  When the OPB is OUTPUT2 that write
lands in the DPB slot instead, so the size the new buffers are validated
against is the one vdec_output_conf() computed for the previous
resolution - at VIDIOC_REQBUFS and VIDIOC_QBUF time vdec_output_conf()
has not yet run for the new one.  On a shrinking resolution change the
stale size is larger than the buffers just allocated and all of them are
rejected.

Store the computed size in the field venus_helper_get_opb_size() reads.

Venus 1xx/3xx select a UBWC DPB only above 1920x1088, so there only
streams crossing that boundary downwards are affected.  Venus 4xx/6xx
always use a UBWC DPB and are affected by every resolution change.

Tested with the fluster VP9-TEST-VECTORS resize vectors, GStreamer-VP9-V4L2
decoder.  On DB820c (MSM8996) 12/52 -> 26/52 vectors pass, on RB3 (SDM845)
0/62 -> 36/62, with no vector regressing on either board.

Fixes: f012b23d64e9 ("media: venus: implementing multi-stream support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 0ad2ea719f8e..c1d508c3525f 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -1009,7 +1009,10 @@ static int vdec_queue_setup(struct vb2_queue *q,
 		sizes[0] = venus_helper_get_framesz(inst->fmt_cap->pixfmt,
 						    inst->width,
 						    inst->height);
-		inst->output_buf_size = sizes[0];
+		if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
+			inst->output2_buf_size = sizes[0];
+		else
+			inst->output_buf_size = sizes[0];
 		*num_buffers = max(*num_buffers, out_num);
 		inst->num_output_bufs = *num_buffers;
 

-- 
2.47.3

