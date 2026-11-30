Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074273;
	b=w9WlFlk10nalZd+zoQK8968QocS8VUYyQxXAwMdD0aPAteN0aPo4LMppOlopEupuj6AA
	 Fe5NDzk08pwR12DjOHSVauQpZjDfIbe40DSTWQDL0wq8mE0SAnGJuiJ2VIxcYYinPDOnR
	 P7X5vJYuZA6n9oEM8L6ktBjm6qKxMIBeZXBYuI/eofA+FwP7eJfjQad9w/jsWT81PvkT3
	 u7/cJdfdpgsdVBRu1dp2G8FUnmh5rUYbrSPB/IfHKzWPdls64UHVcNcji181IB2LYtyzT
	 Mkv9XTQdu42DRQBcgjyvFMnoTY6OPvjZaTZ+Vtjqbv3bh7SyO9RKFbxRMluFnSYEMww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
	b=zK1li2KE8bVEWcGpRG7O9QnaLdNJ/5zw5N7GmjkhEiJc+clhn7JApZ9+/LG+qA1WLb77
	 +8FPeAZloHK2Kmz1IkbzFRdT62NP8cyMfUrIEfxsc2h6cmuAHGiDu5/YdFmW5KBfZr2Sr
	 mfzQX8usSGIwQqcWoy4z8VGMSsLQuGqD793/uVSUeCs1/YpohsOM2Ab21n23ySgcMBleZ
	 9SvyWtxHZyfY25ZwszFVyPCqFWPNcLDDbNk/D1otgg9H+js/2DSGCfujBRVCvNxZXrH8b
	 1no82cUizy9TRSLZ9USeGTn48UOu42waV8pU7yJIdHIrQitRqtHsq2fxqYn28AQ8RBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1DE606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKtS4083352
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=; b=nInNiKMTckKxQUQV
	0c5CRzZLloITetTHDoOTnMc0R19PCp9SqA0N7DCJ9/nzxG1uL9vbMCKcA8vtbWEt
	XW/ZuZbq1KmUahXwqfT2Wn2LiR3EaVjpkSE59/f+yQsZy9/GVfwSfpkDa7J/wYiy
	hlRtNdnt6cG1kvR4vo1MtYSKrPrbg1/OvJ2RyMwNCv8HJrubq6z40olFSnbV1S4I
	JcvM41umbOMXiz6QotXsTScG2FCecvobRkHXhpJifVtAnt/CeYMgmC6ED0V9XHPv
	UjoFakznlHNhOop/WxbhWqqePQhNajc9kQX1T2TgZLmGrKOZcn8IkuBaJ0Us31e5
	u6uJ6A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda9bt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so15985799eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074272; x=1796679072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=VkIhyMADkEl5YCCAOJGTvYhb/yWOlZ3DBBVziQ+T+11oB/yl8BAYpw8ihhHdVnk4wv
         TXNKaqOw6fjZbV3zYnEe4kvU4GiUV/0zjmEKwffhcXXFt6bE08BBV+EYFd1yfiTGf4GE
         G1oFm25uokari0jKe6WeTlZrttr3kye8oSPOUBgwk8ja/Al//iHz785gZzB+AOr0sIf9
         W11ej4/Fn/b65/08lyWXG9EmHnAfT9Ixc9BUKuXvQryTMUKxEpS4RvQywewLUSbx0Qqq
         sAzLJ6QUmaDB0gkNdiS+y/6R21Gz2KlL6aM1lMMzv/NqW29PQJWDcb3fRtCwj4mPU8F7
         T3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074272; x=1796679072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=I57yMTSfxNrzeEhyBPPdNMuaJr2aMIAHKXRrILFvX5jcnL6U/Fvbhc6J2jubBF2KVX
         zR4mbAIbSAaLpCOk0V64JtbPfKxxO/gSlE4sq/ddhCUvs8ge6VpaWsUZihJ83TgTKhjb
         iPxQSzJhbkAomhQp/OtTBoqRjVDaKyRJd457c/ts1cqTB+7Ml46jg8/R5sozeIR5O176
         9earh8SDjrn6NsyE1OwoSFGMDsFOgcaOteo1VBVDa+jSNfTsITKyuoZ/IRhmQpI91Ibf
         rq4Es1M2HQVfxYuGhT2jb1NVpacB6UtTcQ3GuQI4Vlim8SqDogCvO2R1CavtXi3A4tGI
         uOYw==
X-Forwarded-Encrypted: i=1; AL+hErEaXi23zaZGpIqk15xPfa9HvNnKR2gx3ZY3iXTLSr5WsgbuOihhepZCJg77LIoFRU999YUx7m87lyOeG9QW@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lk98Zizgom2mB0hpQQA0bgz4qwmwazYgw+yEP9VB+IO11mD1W
	ycj8fx/LT5EA+GKxWwdQZ3fuwyo8jiqMVbOuZsXYZ/KSdvNeQY/IsB0E+C3MiGDJSspnhjbzkDk
	u8JJX4Dt+BNlRGOJ/dhAQS/02gLIlU1cdfPydwQds1xLNkPGtGqnDdZvlfBDs49htLeNp
X-Gm-Gg: AZFdTZeSQgemwHD8i22uT3g++mVsXZb4n0+2qzLeAYsV5iTUDgAg8Le7fHyeXKvaZPw
	lp/RFqBxiVfekkmDCU9DAIlTdebv61lOq3LMYoKS0CukXGLnmEq6a857Fz/YxR9Nl0DR6krheg/
	aQ7Gx+OwIGrWBM3j2pJxgPRhm7VKG6vOdspc5v1DpAiBvwrX6sp1z6d5kZpBKok4jzThazeMqA0
	BSsj1Sd6qcNwhW8UdUZLVh59FtmHvKNEcoA63AvgHvmwvYoz+ynl/yGyMo9RQjW/dJRKit6+HbR
	fVX6IkvruSTZeCmZAbDzJKTg3cT/xCZJcUGe632dlETT5wkn12rNsHwcCIDpUDkW4wpacHXGD6v
	R9+/WVL1dWNWXmOZqMSCA/c5MlSTILu0XHKhzC5ucjrtWHnAMX/UhghFl475f7nXlH1fasf2gri
	qZR6oLxXIZ
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511778eec.11.1796074271485;
        Mon, 30 Nov 2026 13:31:11 -0800 (PST)
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511744eec.11.1796074270773;
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:34 +0530
Subject: [PATCH v4 1/5] ASoC: dt-bindings: qcom,sm8250: add Shikra sound
 card compatibles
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
Message-Id: <20261201-shikra-machine-v4-1-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=1514;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=KSrSXEahZQMd224943c8LnPie0khXp4nfj+R+BunIW0=;
 b=nGR6D0byZmRk4NCv88bvVhg4vkZmj9LfddK1yo8u/J293OoSyxw7NJlpqxXGZ8fDeHmUJKbgb
 6O6ihM632wXC93J0lcx0rTDzO7jurxIFNzIRWrM/7sLw5BScdBoCqxq
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1xOrVYg7wKje
 w91VEZCqx0ABsP7vdqHrmY45ucQfW8/vko4uooy0NMgaeAE8m+OVxMUNeATNQM7IM8/1fT4QcVt
 jGcXumeQCg1ddFN1qSxULp3D/Y5XRsg=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0deb20 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=IO9S6bmGf6N6HOI-BKEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX0q2HmX+AxwuO
 hX2sllog/Vpk4tBvyhk+eV3lgsfei6SewYC5JXCnoV7hRrHlUoT0/8MDe1uY/1jCS/PfKWSu//7
 xvqQUGsjxSmM3mKkS+ItlE16TMPaOjQKLSctvavn79ESqkT52lgj76VtazXcaiqRz2fucEVhhR4
 lDEFFJPruTJ57bZMuf6o2UNZ1d0wgJ8EVCsSvdXNHLQ6WpY7rRaPLFhoy8IJ9/R2s5G7AbnHwCf
 ss3E4ozyMPSycsqTNbfqyLf9yj4vxUvbQ2Qr+KyRfFN0x8PoP1piGxzV26yxR0b2VHz4kRIVao9
 xI+3xCxuGHzYclOukfiztkfjo+CeHt6rxvrWA45jQlXsurBjZgIxVQM9ljE8+oBqTkzKep0SKmI
 fRtORQ6BgJMRE1iGCzCsGP2EOYR8dDALAUfxzYR5/ZoqWeOq5Wsv9gcLAGqbvOmw4hQ5dfs0QYu
 +VAwB3oG2Wd9UxPVbCg==
X-Proofpoint-GUID: Seo0EmCe1lvR5EFtloD8VD7nJqhNa0Qo
X-Proofpoint-ORIG-GUID: Seo0EmCe1lvR5EFtloD8VD7nJqhNa0Qo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add Shikra sound-card compatible strings to the Qualcomm sound card
binding so DT can describe board-specific audio topologies:

- qcom,shikra-cqm-sndcard
- qcom,shikra-cqs-sndcard
- qcom,shikra-iqs-sndcard

Shikra EVK variants use different codec/interface combinations and DSP
processing paths. Describing these variants explicitly in DT allows the
machine driver to select the correct DAPM routes, controls, and clocking
behavior for each board.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Prasad Kumpatla<prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index a890fa288a76..1dc164e2c73c 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -57,6 +57,9 @@ properties:
           - qcom,sc8280xp-sndcard
           - qcom,sdm660-sndcard
           - qcom,sdm845-sndcard
+          - qcom,shikra-cqm-sndcard
+          - qcom,shikra-cqs-sndcard
+          - qcom,shikra-iqs-sndcard
           - qcom,sm8250-sndcard
           - qcom,sm8450-sndcard
           - qcom,x1e80100-sndcard

-- 
2.34.1

