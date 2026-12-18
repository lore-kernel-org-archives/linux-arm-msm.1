Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587895;
	b=O1rRI3egehOSRr545SPExciGyVzyfno+/nH4s6CQBNEfZKGNLBtVIke19y+MCrpc+tfM
	 Yz8D7fGziOUNn7bD8jqK2P9HXKUCmBRu5QSwW4jl5PViWI3ZKhgM6LFvqNRI14K+R9TLt
	 /ECoc6Ukb8+Mw5tveG+VBqvQKX5UuAdTI5TRG0cpqiGkNbcqGvFLUNsv1Sf++rVQ3Sksc
	 xvZqqfCMh01QZ5gv2tDlCojXDZ3iwXSsKiCldC5mHBHUxvy5rPOzYI3LyDLd77R3B+RWa
	 GQH3yJVhwzJWJ1wTubIxUlwnScjHT6qbGDSiRYhQfzfqOCIqCnPyuvh/7lyfoCFQ3HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
	b=QgwVCZyhx2GeGEg6zoIeQMyI2LkX8Ns4RFU7ZjLpUf0wvf3iEJ3MGSKqM/ULEDXLwE5L
	 ndwYroX8qskL/ZY8SE+RuoDRe8y6BW+HqOncLo4nLfVtQ9TE367qrZsTSzqVDH9LdwgcE
	 GvZRtHVEt37DJPxkQ/QyEdR9axS2zQb95RJ9VC4Z3a7hJ8ZninzqlF99fNztGSpzWW+S0
	 GpO1ZY1yykRkCHkCtExCX+R0TpirqMJTLxMQMKZGUs9mA4npSP2/6Aa03ejJFa0RBl7Kj
	 Ns51qT7nKogvLoT21eKyWTwSrSZuZ8hy0KkORs6hwcS8/TIt7mXa5AYbZQADn+XZa3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MI8+/4wi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D900A606A683
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D900A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MI8+/4wi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kq0sSIhX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QN062637390
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=; b=MI8+/4wiQ+Cq2UGO
	Ox+Wjo7SwxQDIYmTytCPdXlr8eB8uQu96GcuCT7BIxeHjlgvTDt/dkz9sxQsnPwh
	TALS3+Ai8pnHYarAn9TU2TCLZp3LbCpUwBDu+ffgQy2yaU+VdZ9/OJQqvzs0gr0C
	n3bC3AKLUi528wYhuR4AVnMVvLeH5+KCp9z+8iFYdfqkTLIjzkQkPajgb31AjWjG
	gmPUgWxuY6a1+63C6PtSnhGlvDXe/9Pw/kn1YqwqS2J/xwzIaf6eo2JsI6K5PFsd
	E5P/RtW4T9y97X9do0G6+wU9i6/Cq6NzZ2d9aufQsv6UxlVlovZUxoDhx1bIE9v4
	UKf90g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp8830t3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso19846515ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587892; x=1798192692; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=Kq0sSIhX1G8+L/X8kUodkRQVYzQZnUNIa3+WudQe80GQVJxD72DxPvRhLgD6686bHq
         D6TATB2dTz/rLA+3mE6F3YddgqcMHWtXRo1RTVrVnNAE7PcypBbN5YFUOT6WJbJZRjs5
         INGXfJx0ZAWM//tyfvAkxoZaKm0Z/b/X7SxcoUSGagiDC7qpvdK1ceSSTLSOMB9paT5a
         35eJSaaR/o8hmJc/4mhc+MYjZIMxfDiPxj4p7kMQ6mcs0d1iLtTMGLTd4cDrDHZkBXwI
         xoEjVHL4xR4AXtPltC0tZlwT9Y7s7j0fRb9DpD01RTDHOgHRczR/XW54r7allM5b+jo7
         cQkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587892; x=1798192692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJuEcqKJMz6lK1OMeDgkv7reSmE7oU7meJs0D0AUnHA=;
        b=P1PLHet1WZw61wGcnf7N//028Yk+QN8dUgqRru0OY1t8T9HzJ2GIMDp97FWVKgrQyB
         3D5SStKf1gAc8kN5SBOT8RZqtgwXEgLiWClW6kxM1y3wHi/kk5hfZZngw/NLMEGX4mBl
         uTgVZqho8E7QsI7AYpiwzKWZMq1CIymc9INa0OkQoO0Jp8AFLw4ze1+1QblrDr9JP1NB
         cDWJJeccKKt9i33dfD/47kSPJQXyGryNF1yHZvMZVddTabh2MI3kpMchG3mVgYYTZ9Iq
         OTpm+sJZcMJPxjsUALx/z04MkwDic2aCrBZ+bpY81AArDoWD58P4RJMzEcZGUUo5iQc/
         Ov2Q==
X-Forwarded-Encrypted: i=1; AL+hErGw4fqbXNsleZTyLYAgU60sPGddI0C416Y72pif+nJ8UtP9NvzlK4iP+twMSBq17Oa9A4inl9kkpHRy4FXT@vger.kernel.org
X-Gm-Message-State: AB4q+uGEfXVQTlhHeudy/QnAYVdR8KiB2OBB1aZ+4rpvv6fHcWU8c+BE
	S6xpnKZrFRnP7TMzxZmH1tLREv4f9lw1XT1DP/KSe3Rjt67BTgtcn2n4GAFHOpl6umtgl8hg0RL
	lva7i4I5ObCZ13EDF0uxuO6k1GUZWYTOMm5tpq3EdR77KbrVjvspRJ2vu3+RCsDtEbcDh
X-Gm-Gg: AZFdTZfWMIa3Q7XkIPMa1keQOEmC/QVdvH2ARuvfsnrN2AZDX0q6mtJ7lnlEJreU/yf
	J8/gOiQKEMZkXaTxUoHeKxF0Xzmuit2ti/shjcMurM0wnEhnU37RB4ys4Z8ZRApgVrvajB/IRNH
	wwegQ8M5ZgF/M5A0bza9LgRZMcMlW8eul8KqvyIG5dWbaEcz5Qg0NoJe4poIBJCu5eaq+ng8/ah
	1rYaxjvn3TnmXvLrv02BOfbl+4H9T8sbB7Kgnor010NvBE/LTqSZS0tu4GH4abUUufUppSOh29U
	S7QvJM2TSV9OgyfPUIwCTlRb+bCSUqyrZQwEMtw7e7xOMFklEvFBbsb1x8mOI2WZjQxy1grRrbA
	RASOBWwgcc9obTa5ztoVPy8LfCQpVw9ZnAopdUZ3j85+Y/IX1IRlho4PnNSFISeR6uZnjfwWMUd
	PD3uSUIdQOHBBWDtqTjA==
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775302a91.5.1797587892291;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
X-Received: by 2002:a17:90b:180c:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b96fad3d25mr3775274a91.5.1797587891771;
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:27:32 +0530
Subject: [PATCH v4 3/3] media: iris: Use firmware reported count for output
 buffers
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
Message-Id: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=1594;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=VJsHY/r3qlt04oAJxoRVZR+Qq82SmRAqQm7MypxH+/E=;
 b=KwhxPtGRV4o0lXQ27phXzxA9j6OlHYm2PprBN7qFsTjFwv2hnN1bK5cL5MpnVIb9cfSeGZNNR
 Dn4FSYK/X7BCFaexpMZqb3eToik4U+Yr8+UPyFrV278/KshTOFyEHKD
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-ORIG-GUID: pG-qlMVv4PgoFRSKznzCByZhhdEjoxMG
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b2503b5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ngQ_FiyG7nPeVDEeuhEA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3s52k6hBBstM
 n3HrEl8bSoVBsyEZKYqQzXoh2utarq30LBpFGkXG12I2Uj3RmfAUihzPiv3mmryN6y++Qy00yzN
 tAahU5bYU59wL30PudqlNFPhCFtoUYCApKJhGVZdLYx5EjZp2BwrjDn7SU2Lctr4nWx50K6Vx0I
 I79W6FgEENC247xWFp1ZrDzO5w0EwaMHfzFiv+b/42wrKyWos95F7vUAap8Hi/T903sYxRHDM84
 aHHkzO3L9CiKIpxUrP8VL/a43gxylQ1JgEDxWhzjh1ZPdRlDAkuNPz39VfpBbiBrE1ydHViZIqg
 V6cDUV+mMBiV/fNeyJjV2oIRkAXtzrBwsGFUcSY83Qj1wgSq2MuSx3QRysb/Z4IrvjjIb4KRXL+
 9jtRYaSaOKPTYqAlSlr0jQ99qzntl4jAXZIj/BkbKXFzvYhlavL6VVjoz0gZyzES91o2Lh2Mcr1
 T5fxrwAam8ngUq/lLtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwe6OCKVkEwxE
 pyQDJDNtM7KiE19Az+u+TPgMezWtKc8AsaBWTAWqYxnjrwROcXfMk32q3XnULNpA+lYWwB+iGh5
 3MQDgc/RUE4W72JzHGi4T7p4wKn3JNo=
X-Proofpoint-GUID: pG-qlMVv4PgoFRSKznzCByZhhdEjoxMG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Once the firmware reports its minimum output buffer count, the driver
caps it at 4 for VP9 and AV1. The firmware reported count can be
greater than 4 after a seek. The driver then reports a lower minimum
output buffer count than the firmware needs, the firmware reports
insufficient output buffers and the seek fails.

Use the firmware reported minimum count without capping it.

Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
Cc: stable@vger.kernel.org
Tested-by: Shigeaki Asai <asai.6265@gmail.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 574df1b8e62c..9845d18978c4 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
 	int output_min_count = 4;
 
 	/* fw_min_count > 0 indicates reconfig event has already arrived */
-	if (inst->fw_min_count) {
-		if (iris_split_mode_enabled(inst) &&
-		    (inst->codec == V4L2_PIX_FMT_VP9 ||
-		     inst->codec == V4L2_PIX_FMT_AV1))
-			return min_t(u32, 4, inst->fw_min_count);
-		else
-			return inst->fw_min_count;
-	}
+	if (inst->fw_min_count)
+		return inst->fw_min_count;
 
 	if (inst->codec == V4L2_PIX_FMT_VP9)
 		output_min_count = 9;

-- 
2.34.1

