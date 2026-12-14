Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259091;
	b=tQscAvVs1exE8SZSamWTKcxfXhVpscxW9CUvhAiWKd6rsxsw4r5ninc/GIRqS67hvw0I
	 5rUUEVhfeooHH9xdSJM6cTvZ0gluj7ewbCvhXNtxGthmqYPQVj8VF1IqFTmjJxwELQicB
	 bR8z1He4RUZV71GVGIzDlSwv7Ca3Fs0BKZOni+Tudd+S6skZwFPCysOJw0jDMG2vtEyWu
	 Oded9Yc7Xo55cAV4paTtMStSziIZYwAX5BZQrLlbUT7JAAWOVIlzkbBkjni//Sdic+V2A
	 U2ElKNCu2u9tRagf1UXq+0FQuPknbju5+Kh0iDpBRFsMFZQFCTud8tJFPmZsTUx1LSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
	b=h8AySKkFFhIIn8LG/e9YCRvgnN/BEhqy4EzUCxzTAKWGAvuP5GLXcBh9FxuflprtKJ9h
	 CmL2qh3B7U7cCO4gkrftYes7J1Ar2IeYfJruMDW2EoUpMUVyAzjEQbtTuYdpRGIl74ow4
	 uysNfXukNZcXVpWRCaDCnZABYyap50eV6uT0mbfdabNtmFo5g2iwL5eMv4fkb3CygzxhE
	 alid8+6QcOdEtIKAS4Fl5xFVZggY56FQOgDSBa7M7wWZRxqdIj5/aaEBqGSd8Krf3peCH
	 C2x+Hbv3ouL70pU8I3wSD4MH/Oym8JEvTvIw5C9iQUaWFjjlTIBD8UyfpH+HnbG/jhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PhB5TaBs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfD2UPLC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C68606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PhB5TaBs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfD2UPLC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtvg3637061
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=; b=PhB5TaBskbVlg5tL
	LBEWuEbvv7LMEa6f9S2rWysl4yu7QkBWUb2tS8EFVBHNCqYNeZAbgfyLkrJ8YOcG
	ytSQKqiA7KWOdJL73r1adHmKGj/Ds0upTOoIjAWQ4W1aQbAseYLhqFTnw+BCRhWK
	EGpWyzlYlhlycwKuT+QLMewU5qgKAylfVeLRBgw3P3ToOi9MKIh+nwdYU2p0nzrd
	tOA5JhKuQmVifUvJ7D8v+3wl2kRXA0Fqu0ag0YCLz+v+8z/IuLOMv1od5BmxhL2n
	XiWpJe5CdGUHnKl10RN68GTd03wOYiA7KqxkHd9FBmNErUp+lkl/YuKXe4UMfUn+
	5lNR0w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd997wf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:38:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso129424a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259089; x=1797863889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
        b=ZfD2UPLCmgD7TgLaSCJw2KbgB2LXXJbYu6DAGvzNPVD+WJKI2tuKNz9F5OipUZ0ESM
         0IEPQT0/Yxy1LSkAW2BuuEfBwTycCDCl0exjKTr1yEcbFwfpDrbI9XwAP3J64up2REPr
         nViIRMezEbc3lpu5m9XxSTlnhTbpcOqtGI5DnlkIIRPWT0mxMcYtConUqu+Wj3BKUUjk
         FPy+k0+8IkHKfcT/7u7EAXhPxmUdTtchkK7kxvuwm+jsPZxtBFnMNW3bl9NoxV7u9/I9
         04Y7HctXPpQC4q38uuOoiymcOccu7kC4dY6OD8FNq0AYumOICQzSQsMe5ThW93BR90S4
         /YAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259089; x=1797863889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
        b=xysWYld83MHVq4vMBwjc6FJYlz4KD/AOCbp+BnznrAdIy1dSMlPnsAiDpw0vNUp0T/
         qxvixevvoqIQH46Sr3xuI1wpZpOV5lRagCYJlDiEcCgjjURSSeA7iIeciQECARhG7ApJ
         w+zHPy4Z8zCNfVz6ku6vFYggn5bQGef1YiZ/dXoyrFfTNVseNQAW69NlG76qKW1v3yad
         5c4HBq7SPYO5NJtbT8jw89a4TyOYIsX+/3IrOnvW0UUGuIKeIolKaiJK1+nBBw4ldalS
         vcfX/I3OtTLFENVnp7utqMrBC6CbFk9g3HXZwa5YpuUvVUJZ6dSD7PUPS+ir0ZPwsJp/
         mw6g==
X-Forwarded-Encrypted: i=1; AL+hErEBoxlwr81rUcHQWn4pjIkdtic9RWVpsP0E1SY1KJOZR80eYUGXu2HHJ3D+oQ7ocwlwmlcJdNPyH3Up0ss/@vger.kernel.org
X-Gm-Message-State: AB4q+uGn4J5Vrv+FXo6ZjLLUnX2ARsWrYzH1LwAqKI0tSirAI1lYJgRC
	pYKkiTeJQelF6cHxMlL+ph5S8+7RTxa5pxdZFdQSccVzKbukpVC9DKO+E/aQlL3VurUf+WtNome
	H+yLQOdhN2kYp1cBrWvr912aWYZ9yvYssmnPhKSSr05c+yu510oM2W9tAAX29s6FDn6RG
X-Gm-Gg: AZFdTZdpmSHANslnaSmWbGLO5MvIJEB3adTiRLx+RUGwcOkwD1/SAsbHo9XQJ8olsT+
	ePTc+k90MbM0X8/jHKaR/adCejV01py4VPr66WjG9+gqROKg078kSknNGKcUs4SymZfV1UCFzSO
	Po3WsddZbiG3dwK5cTWOGQfEkrrjDpZ/jvOk3tw9jP2xG7VgXiU0oDExJ1VlRkWjCSAzW9C4pmU
	Y6yuZGEWGj6xWd1IqASpc60MHjI1EH7Ss0rQQ/vz5dddwPf2C/pTwLGGeBHqTkbewZkzQvc/eiI
	6+tdX+Icbc2RDqdIB/CQKJdwyq82N33UpowWn0KPjA3Qsid20OTwEDQ6uSsiI4H5Z52toeGSB/m
	bVpm7eKUUzkvjmxDGNTQSCz/FzRiImCETa6s4vmfzRjit60NEtAdDCxEM1R3mGsSAHtKsjnOZ
X-Received: by 2002:a17:90a:dfc4:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b92b4234cfmr152498a91.41.1797259089218;
        Mon, 14 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a17:90a:dfc4:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b92b4234cfmr152451a91.41.1797259088589;
        Mon, 14 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:21 +0530
Subject: [PATCH 1/3] drm/msm/adreno: a8xx: Extend GPU speedbin table of
 Mahua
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
Message-Id: <20261214-kalambo-gpu-v1-1-9a526e4d34fc@oss.qualcomm.com>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=885;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=W+WHiGs450QZZKaL6gpcx/x23rbwxHEvo7nqecQ7msw=;
 b=bstN1ycQcAs3oiFlB8jO2CEihkt1L2gRRHslmyu28YW7wnYieiONxSXtf9U/vfKQNLm97PXG/
 dtCTzx91RKBAMYKSrUngB0SygL7yU9vNqa5whMTdP7pASARkeOpSNjd
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fff51 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=92do0itG5Mw8xxZS-WcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 1ZCUjhbamR0hrFlR-uNTNkdK3oUw6zC9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX7n5XjSA3uMzA
 lHQtXE+HOXXnviN+2YxXX6ywG6vhVJRyth73427Ovry8djDtPePV4xB3gI31IWAinSlGTgPrxi7
 XPyQIbh61nAEs5Nxr2SywzMXVO+F0Vyqcz5yCLUIiAwfIV6NuzsTfhoC1+Hd4a13rTZveB0Qk3j
 8bzOW5+YzjDOGs+SsjrniZrFSV3Ix/T3zpxSxR9zn8NFZ7D0kCirAUVVszpDjVRYrbn/cu1an/M
 2uBP7JzjTeRWGnADFISq2Ljnjl2OY2D1Lpm/HrzgprtqW1PDkqZnqqJdBkxd+jvJHDO6+ONXDLR
 1vkDNan4Uz79yNJNalvVXPiaDRWgg9IIagv3Fv3KspbFHa50+XdfnHt7M4wm2hAJ8mQJ4CPpKDg
 FtUulloPFf6kiatf+YAmQ6dlFzONeRvWizfiTmZsifXTyGyWRR5m7PWfx4redOc2sjJ4gkFhP78
 t6XCD5yULx1ubBDJINA==
X-Proofpoint-ORIG-GUID: 1ZCUjhbamR0hrFlR-uNTNkdK3oUw6zC9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXz8FTzaf5lUvg
 jHF2hAH2njNvj5xI2gC4zQep64aS/ZVRD5u5sWRTCiu1hbMg2Y3wSD899wMB1Gs4Bf/xurgT4it
 jC9707tqu6COaWhoBSl8POD5RoZUmGw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

Add missing speed bin entries (indices 4-8) to the a8xx GPU catalog
to cover the complete set of supported SKU variants of Mahua/X2-85 GPU.

Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..b6c5dfc23646 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1662,6 +1662,11 @@ static const struct adreno_info a8xx_gpus[] = {
 			{ 388, 1 },
 			{ 357, 2 },
 			{ 284, 3 },
+			{ 325, 4 },
+			{ 249, 5 },
+			{ 225, 6 },
+			{ 202, 7 },
+			{ 193, 8 },
 		),
 		.snapshot_block_list = &glymur_snapshot_block_list,
 	}, {

-- 
2.55.0

