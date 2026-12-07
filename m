Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666543;
	b=K58DfP9ycVB+tIDQvBmeJgqOROufAEoPdTnd8PTILTLqRm5rjjmLmfNxS+lElEHjtrWB
	 k9MP/5ilLIuRKyb1NV/P6eBdLCEbvOnrPXqsmY+qNuiRe5ZfEaa5LohGOwEGgwU2yIRyo
	 eRG63Vbzh2NOXYvtbI6+pcloe3AsdcqQOtOUhr0x+fN6H2tMZRCbkIKqxAYD8eaifCSdX
	 6AiD6rTOP0J7hHWxSJxp+coXirswicnybEH9TBlioVca57Dy4eJYwkgALpHVLHf5ff9yZ
	 w/BPRmUmehTYJvSOQwfFSlatzk2yE7op9Dxp7rwnA4z91b+EIPSjtK67tFDYr7jrsGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
	b=xxcMmQC785zuNsW/CxE55Lt63iGnC2xuk8CQkukVmcfyouEowadY9NDiebUNC6TBHf+Z
	 72had4DkvFNyE5Ky00NhGcruwViPtL1Djd6wDVbJcwM0FyFUgyQ/k37CvcOYYSQG9cTcX
	 7M9zLoYOMQ/VGT/A6846d4M/xInVQ95A044MzkPuVy6FfFJcQFkuO+peB3x8MGM/V/aNT
	 1S9PUmQ9qddMyD12D8aOQrtCjPI65vGWAqdIqrJ+NUnNPm3qH9YwMMNBRt5J3AJJE7Dxg
	 FKVM8z0JZvh42v02/9ixTtMxtsz4FWW4XZ40nJcOZnvCJQ0CSMv1rshgvZrHCuXySGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B0B606A334
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 18:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B0B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVvZ2887500
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 18:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=; b=OWgFm7r5HUKJheT3
	sfUoTuNcw8SA/UPVCRS+eLuvXQaB6CsZwdBG5bfRhIiWskRaqVKukPVuSqcFNrfV
	w4O8012OpbGPY2TpCQB2Gn6dwMVRb4FfZgrF87QbNjIS7qUVFic8FS0vovTdBlV4
	AJAVzHISJS1wPB9oRwh5+2o8hyT+ZhU86x1CLL0yVNfMOH4NUwtnEmBA8a+dT+LK
	i6WsbhmLn29ihhB8IcY8Ovd9IegugVxMUN/W9vYsCnvYSpE/VmKyIhJ+LB3qPeSt
	1caNDK0Lys+24doYYB3vdt1RXrjFmVi5Akpi/wP836ROl2fYjhQPc63qmvKL7iVm
	4JQSfg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8j8xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 18:02:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4522579a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666541; x=1797271341; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=QK0wnYRXt98FXWoKyia2l2KGJ+jik2SuUo16yZjn/fQlZWbW7hdSrChQQqWR4a+TZk
         IPrhLAIMCFfQVImyixO7bDfgGlXV1Zepw/2qvosWUw3LRIFuei9OpCOQRC2yrvcvYpHv
         1eCgiHDI8asU84ACSJXAl3ijzpZwa7eVIXe7cWiyQWfyqV5JUavTfG1G3Qbun7lO+1il
         0rFiUG5fQ4lEr2D93JpQTRt9wiZHD2H+iOGzLTFerry7o/l3q17Y++JV+ah6EdeMLAQS
         ZLvxSdRmLZCj6pfq9ArbJ+XlcbczgQeCQ+9uWPn746gov0e62e0gFdsKx8ZOk5RSzSKl
         nQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666541; x=1797271341;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=y0Fc6RiA99qlTdojkC4ds+CMpgdFXShLenrayqKbAXfsHGNoHpmiQJtX1VzPIiDbBe
         PnxQ1OrYMX1MQ3208JCima+sO6zvfI96/3EPMttYiO+/EIg6TEANggnwbTpVXG4mTJKa
         uNr5nDjJJ6wcvA2CbnPArSExawXZFZeqqpiCEGfUfvyCPBchSbdAgkaakyhoPWc+yjpn
         VrpG8f1zJUDfn6Ag7N9po/gCFu2RbEC0ZuXmM7Utq6PPcJWrwe/Z5Wcw8t9DYVCfc8aG
         dkjhSboICD07XiY5fxLHR+SBwv5edkAdHevMDumDjnnqEHdQu1WcPq/NnM384kqNYrDl
         P1nQ==
X-Forwarded-Encrypted: i=1; AL+hErGryV3ECDtWCxmMk7JbAzktwL+O3egOtMTWZggq65KgUSWdP3SbP4esntx0rucjajrC+mV2Ju+zW4k93j+s@vger.kernel.org
X-Gm-Message-State: AB4q+uHeQIAxH99nv2aSK3xrVqLgg7pTrXu4M0lFmaUz/eI9+neKsL/W
	e9jw6tyCsWq2YW8fYLJqk9VwOi7ZDX9GLPFrSb3nxajosH8e3ue2MdILW9M12XR7Ab7FFScAAji
	17SOfG6R3a8HTQE/mBA83dYWWHNpm1pKY/AP4NWV1fwzGNRE3WpGF6p9ohFa93mjgFpkc
X-Gm-Gg: AZFdTZd6VnfBjlS0UgodWQD+Qeh8MvzkIQvDz3qQ5mJvw4jyzeB2Nm9GI9RPdK7OYCp
	45CxwjoknJZKlm3N5bb1CHKD8rDN3cl+rvWAUHeV5EitZekgQzTKEvKc/twVVSXpXpc5uY/CyaX
	iTTPXRc+klWh7vitobhxMVjqcVz3SySD/Xl/MkWUIRPRo66DRpJqZWsb1J7dzvrtE/8NjjJrIjO
	nhAv7B9nMtg2Onjc4vT9J/MtbjE+w3Kk0myNv+AEOD4+U1n2h8vHs2nfOaOtp3jQkLv0LvgWT7A
	0PL2hDWpogNGlvka1rVzivdS0preaw/k5e0Ebse+zaLaJg+qWkxoLPBx4mSqk8pFwGydXJvPzsx
	ObWUaaJRdFC8LsX5u+yBNwEGT+l8ggJXBGwHAxG9azosbWIDzv85nnuA+uJQMeeSCAW4aXTDLFG
	6FR2mMrN3ojQ==
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100367a91.40.1796666541406;
        Mon, 07 Dec 2026 10:02:21 -0800 (PST)
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100326a91.40.1796666540881;
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:40 +0530
Subject: [PATCH v9 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
 version string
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
Message-Id: <20261207-add_shikra_support-v9-2-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=1281;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=f/nwwRyjnEUJbdgBBiY79dBsBgqzfV4KSRegkdQpAWw=;
 b=6m5fL7Zk1lS83rEy8QR8hGJ7zlt3wg85MJ6KFVZLxMM0LCvHteSwE1R8RiCnjtHCIgcQ8oFs9
 st2+tuXE9PND/OysE6plSRo1Okbr8gSj0OhOD5R+9OlKzilWI/MBYqT
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX9ov+T/nFzaaN
 5Dkv48aOZrj8yYGP2eqHqy0B0xlQOi8GEes4fqIG9pGC6MTwj6NV9EGZ0oSSGYfO6iN5L6/DOe+
 ghQA31sZ+cTC6Te5IkPZjFWNP0COmBs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX0NxfBVICnmn5
 I3iMVkMNck62zo61812cMTKteRPMEGgY1hsgVslmnL57gCPhe32tOCtnzHt+CwkwSsG1OsCixiz
 zVJr4Hx79mSR2gVMDaa22ju7ONCcIaX7XHGGZaVJyC/HT2G0gM4e6bxDoPrsC30BkqIlqhrnwZB
 Ky+wEo3HFXybDBW6ulocD2ibqoS8LK/d46XU9Er/fDbxyBrT/WwORj6AY4wS3CWu8n2IuWwA0uT
 uxDBTgquJHG6w/3kH5oKxdDnkqy2WHtjTQ4cAvMCkUWieaN1Ts7R7KxGz0+/dyGa/V0kOgdp3Sh
 I9WiuuWKIZaTdO3ohJRfQFxO+M/+oiGz6qOYTUPRwFxdAnS/ctztl7E1t+xlWFNZoJzZScM1/N/
 3eo8AhEj7BvEHVE6ht9CYR6sq3/ppF39QZckG2/5ebpTEVdhcMHcWJVt/zEAJSIATdj13QQWY/I
 ZE34PTzXaB8+NMvQ5yw==
X-Proofpoint-GUID: VDdjHMym4Udz55mjpKf4UmREMxZXKcnJ
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16f4ae cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: VDdjHMym4Udz55mjpKf4UmREMxZXKcnJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-macro-common.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 10ad682019fa..573b2145e1c4 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -68,6 +68,8 @@ static inline const char *lpass_macro_get_codec_version_string(int version)
 		return "v2.7";
 	case LPASS_CODEC_VERSION_2_8:
 		return "v2.8";
+	case LPASS_CODEC_VERSION_2_9:
+		return "v2.9";
 	default:
 		break;
 	}

-- 
2.34.1

