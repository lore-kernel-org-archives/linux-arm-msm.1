Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074478;
	b=xMjSr6CV3WM4hcNUisMxIpDvpXh5yhl1Pp9REYdSdyvbx4cFCWYATlsRvU2ppR4FxQcP
	 3kFm756EHsGXASzENrQwhkmOWbUsozJufg8cFJ90SDcQqgCS//K4s5vU1M3WOOUYfi98v
	 N7hR+NJFdWWu0sIRWjxpe8V+Nb7avnuOfemxRLG+oCtkmj4LGnFDzvRscgTWrlpxn4i1H
	 6ontUe4lXQk6OyY5eWlYe3ITongpo5x5594t5tGxPMB7rGUriKyFmsXv+/19HjV9Jop3G
	 xtyMLTbVyWNTN2Yr/h1JdR2RwsPUi8QvTxc58EGU6wStfSveRplrzumT6UjW8dkZwXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
	b=l9vHh3uy12AocyKMOGHrQIkwmHB8yF3kHfBtGUGgAnJnRo6tCdHW01QlJqbzdL6kHTN5
	 YTT1ZZwNWhtdX72EpExZlRxVZyaHRNMVETXjHZGJdWlNcPwBgIcEa6ItVhvK5R7xSimQ/
	 a3Gy9nWisS+kNPshhJl3M9WUn251D+J25PbbhcCbL/CcEia07jXsrT+ALJ5qmuILNlWgX
	 f/h0KJvj+ubw4AshvTVZtezvKXjxdINXRfKVH+if18Uk1wZxed2hEC8N4bhr3sHe0116w
	 jKe2KIb/Ewu6t7gECfkXEs93qmQkBcwMLBxFExgTnQXL/Lqoi8IHnxpf6zn0ykKwPbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0mtmlTN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C6D606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C6D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0mtmlTN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKRS6M1194906
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=; b=auihmpySL+88vAJp
	Xa7a0UpoCEKtXL1PjmukUXFhuzulkZ3JBZ9vejtSFJb6mupdiF9XnPKMbM/qyLkV
	n60MBOC+nqBrStuHH0xUtDEDMB6VJdWGBy/LmVvU2Rh/CHF/25kAJO4qdn0QO2s3
	s40Mc02bbSPCoidQUMPiqETtsOWmqWSvXJYITUPr8Tquo7uIFRRTNyV1uQvY839j
	KfAPfj0Vzzy12BRfkcWlLMLtwYNoh9KDIQI0bRQLbksrQWFAzDj4b6Jy10ooUlZf
	8jAx2ViE6vPT72ZRNsSzXy98JqbxBUc+mklQGXhFCFrzj+nSSGRVKDNATqTtx+Od
	8P63Mw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs68y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12906875eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074475; x=1796679275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=e0mtmlTNzES/FSQ0sd3XIDnQJhUUoUHmRCyRzJbF7FPM46gS6di8AhFvDkKn9sryZr
         1PALOPHmc/hwh4tGuRP2d8S3xxaS0Td7Cw9dYD5qsWJiAi1ZWbNyv1BvDRBcyMc8OJx+
         F3csvhy5+SjK+edNLygEagvJyuoxUTnmc99MxEfYTAOhcsg87blyci9uPgiaKuHRpm0T
         e4JdVoG3MCoaZE9nK/5ogCWoAKWcj1HhuLRH4RX/V/XwSdFGgB1GppLsbwzGdl+7bUbz
         xiESeJ2mZwwQwpyyZ+fhd029j78v4chO34cNDjhVDNRyf2y7/yGOTP7jJi9k7MGdZYap
         vH6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074475; x=1796679275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=m70+ASpGjXPRz6B5xXZzBwrxs9uFo6PAokMlYr5K+X/Noa0aHCQgfcB7+julBYJwOb
         Ta4tIH79H3x3+Hh/bMHi30ySBIX5FTp7ClZSHaYQrfReMsOnzt2YXaOnBYq2EBI+X5MD
         77N1rY9RdANRCbj8Y26OCpF8TJQkkkfd6l1tID3hr5FLRiz2xpNgfCtT7ZYqWX4+ID5R
         Lb4lxIeoVug+1HX9ESLBI/rczRTvpMHCafKFvXcigK6pUaae9Z245laAx4PmrWMGShb3
         yBrjZ+B2VhoslTVG8gssOikEqwdr8lF+FFQuPoPDEBnckCEB+ngHYIoilzj6RsfS/KaO
         k8MQ==
X-Forwarded-Encrypted: i=1; AL+hErG/dfi9Wz9fM4cOg9K1YFPRNIC9gHWYb49PDZ90HhN+95DqDpM5ef6VFi+ljnsNNtr8mLqDzrfmkFzYV1TL@vger.kernel.org
X-Gm-Message-State: APuU4Z8OdSOlx/I7GHR8bWFtf6TSdIrcOMH64/38PlDg/mRE74DS9knx
	f9VX47KttSGCDZyolFbnkmJu7+mzIiH/d2vDu/05rQ6DVyhTrYlFewOA0Xi/l2ROq/NnQNwfVop
	xJollOmM1osfa09a+P1xY99ZZpx0LDCiqpMkkmJFOe+a5S4fMc/HrQgq7w7h0HYVSH3vz
X-Gm-Gg: AZFdTZdkK9Z38jB2T4TkAiNKf6mJDt7l4Hfeg47RykaGkr5UVFD4Sd6AKwx0Y6QWDuL
	t7sKg6Dc8XgEzCyUyGD62SsER4GObON1AR1j4j8q44+85MHCICpO7WZBdV2t3lHOLhiP4P5UY9O
	4gQQnGBRCESR2KGVfrTR/hzScBYsoo820QkmGrMyjyt5umlVA5CpaSGEugRCKD3yIhoAnfn1TWf
	ChUA3e2kaJSq64wOCVJPzWOvYKlg40/jUTZMmkvPbvWH6cVCVY/eHAsuM03FrSvlfFQ0ycT8Vv3
	37jC8E1JDuy2mohPESmTVESEBaqZBchPrPt4gT0+kUuNhHcn9wVkYf9LtprwHOGxXo2r1DM/O63
	Gua9/VywyR+/dWHtzRorqcJP9MfmaEvh/17cbID+r7BIVmO2Ti+6xq4ka04LoFSRsEvg2sM02zK
	LB8O2DgXMGvw==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202920eec.5.1796074474530;
        Mon, 30 Nov 2026 13:34:34 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202886eec.5.1796074473988;
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:57 +0530
Subject: [PATCH v8 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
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
Message-Id: <20261201-add_shikra_support-v8-2-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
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
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=1112;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=SZb8f4y+c8VKXAmObSVzyBxPR3uylj62lbyHSZIa09Q=;
 b=Pr2xK4DPYvrLC++QyBsKE9SL+xPn61YJaXGae0xOJLbFmMdBMBtrwxNFD2CvsElgTePZ8bPHQ
 DFE6Xystdd3BktvGnMIb+Y88dTKzvcKRUfPPD8iKPoyp9JDznek6UVK
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0debeb cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: szbsEG6LhcRkW6qOE7H1pgloeJ-sD0Jm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyYSLAOteMf9M
 iTboZr0NWRCUMS6IYa6/R4q7QA+pjanLKR20KT57qjW5Fb3BxMgxCYWRQYnwrF0lb+mtA+yVeya
 phpmajgfWj4TwW27s9rma/iNHh3F12k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1pOZ8vrRhmTi
 Hoaiee06NbwRWHnh7MiQiOwwxH2Wqlk/DUESxkWYU2EscSVBVhSp+7r3A2pzLXDRf2D3zD9RL8A
 X+DGyy13hwH6+LeXfuQIf9CQR791zYnwwos4Dj81/xPC/LWT82X/xuRZhV9ogLlclEU8YcFvXAL
 MVI5JfJ5VCCbfD2/XBr10q0Nmu1DWCoVM2x5Bvrs8hu2xTxWU9N1zSrtoTcQpmEkZcBkJEcZAA/
 YR6HKXhpPyiyLXuGrubbqTLo3oqUGqKMbMMGwFiuC6rRFoRl9yUYOP/M6YWapW0ZkIolSAiY2/G
 jtCODiDkUC7Jl4saWG0aivgex0JI+9D+PsjjhzcmH4zdAPYuTCRqwQ4UnSrSdJiETckozMKMsr/
 qR5hX+4FDeis20YwNQ2fV2BzA+D6EFJBJtq3ZZQ7KKFVKvjXx6ONR+gL6AhTDZiRZZJuZ/oW+8a
 NkwjChk5FAHw+HCJqFw==
X-Proofpoint-ORIG-GUID: szbsEG6LhcRkW6qOE7H1pgloeJ-sD0Jm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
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

