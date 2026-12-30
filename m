Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612386;
	b=pLPW0yqlhMcnbYWCnjarM/TO6S8MM+269sSWIqsGiQbueIzrn+ThiMLJMqN496MYgPoN
	 VJdS3oSgi4JoW8/Xn/s5lvDIro6/7X5Q9C3JQuzR9yJLgfYLhHuFds29nGdPvhXpU/Xzg
	 HFzQwaBVviyvm+a8SaYHpD8wzPZ9626xxshyu+9ldHKBlU864ScYeLufcMXnhvYQ3gMod
	 RcYGxXbB/iQpdeWmu5lCVkGaMY7+V/0gPMyEaWZZKzFRO4a0SuZlUUxMwmxLaxvvLhdvU
	 7lwm/D1Y2mrH3CK5olQspOEXcX3F00H1puC1nFY4P7PolL4W8wla6RCllmKA5FYJ35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
	b=I+XSbIUqTK2b9zE63RHitJsPIvR/tg6jgwQO1/UMFoZfPg4bhKCeW04xEXLsWeBk2DNn
	 9+ZrC09Lr3z3ykpj87BgZTMgENDahx9RCKdJ1BxeLQUOyzCPBTeEY8ZdInUR3DFwFmt68
	 YAZJmUmC4FmXyRzu28vSrPmisq+9VFC270k84V5E5fHjQuUE03A4DYY3qKvqaFpUfrAa6
	 FONUPojZXZIx2xzX8jWhwMueD2AoSw18AOGDM7Qh0f4yyv+Zl8afAvr3RSKonzb9LHRZY
	 OPixfYfQCmTYubWtcl/nJ2o6eh/Uf2j+nSm1kBw9BJcn6to9P++YsGrJaWuIg4Yswxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ax1bcDHw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVNXQ3rz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192DB606A684
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ax1bcDHw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVNXQ3rz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbhk91367020
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kqNSNqWZtBd
	E4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=; b=ax1bcDHwxEA8dDJ5c2P1q0QJ4kG
	8dcX7lsUvo/YnwXsc6XjNFOvAjeTqsiTh8aji3TlmUMEJ2Q5eXtQBYrVQO2CJ6V1
	TTEY14birHazYzabQsUD8BQT2olsD/Iwk6HO8TzeRZW3UikRbdreUuXmTI2js5w+
	RIpJNS2E+vO2PMNMylonaImJoZXaT6ZWgWujj8qBucFCb7q3LhHavK3Euq4Gu8f0
	imiq8KJuxVv4Kv0ZbxFdICfOLJ920Snof9f5yWQTZiqH8K1/fACs3OoyoHf4/5BZ
	Z2iTydRgdjg+3nYeU88G54kQ82oJZAR2QOkk8yWwY8TucovxS2x1T4A2+Aw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89jax8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:05 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce19537cccdso3157250a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798612384; x=1799217184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
        b=FVNXQ3rz9BkH56Kbqr3pSm0gIKvhcTD41DmzJJPJ2YCO1FeB0BiY0GQV+JP5IfyRKE
         LbrpKdTgjZ3+tqBvyfUREwIu44hvyYCWX2vGRgob+fbbanK39Zvl3A9XecUVkjP9TucF
         FxSD36/sWS2HeUfH9tJwOxjBmXq2TnG72cTRUSiDwRfwMIiyB8ifjPpKyjnVxmHIIu+9
         mXohOi5ND3L7ttCiV5U0RzgpaNosR58Q2nAjHWiNussHcuWwYiynZQxWugwEdVt6+Qgk
         GnNPrz3WqrbCwDS4EaPYMz5cwS8OpZlWUmyw7L8jGmZbpNtdshyks1r5HFnc4GBP7Aai
         C4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612384; x=1799217184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
        b=YJIo/1PueGVC87BDnWsMSeOO2/zmXx9MlRDDeFr03reEoNxXd0OSWsOqeBOcKdJvbN
         zsSr8AuUU6y/eW98fcgtqogIYKTztjWOSHPQxCL3CULsxmtRmT2UQumFhIZHAcYK9sPM
         lzyRA3UhvygcnTRbh8tZKetURj8olDjdaKqWPqj6YAQb1Pvou42PXgukRZlwn8KeSb7i
         C+KWl5X4ymnxzuzzOlyLM3BC/bIQXCPty/d+YBsBoxZb4pytNkAurrdImOAxFF9JrBlO
         zMjX4IzGXk9JULwsPmHpTeJ84S10IovgrXPdYGpzpmfz4W/LkOQMRScTJDX5lkkOdaFi
         57xA==
X-Forwarded-Encrypted: i=1; AL+hErGv1vY0OdnDjxxSfoMBNIxK0DRVZlZMLN6G6kNT0xvesdaD9JfeYwDK8ID7lZFWBpqqpyDH7EcBN6vMdwuo@vger.kernel.org
X-Gm-Message-State: AB4q+uEAxHHzGVvTp357Xh0aIf15KgW4uy6YGg1nn+Gz+k9/anWZIR0O
	yYHmQMrVibKIi6kLN7167iN3H6S2NnekNa/Q/K2M0ezo6ID4011ckMJTz2UCxXfZ9rE/hHlytu8
	IrslZofagVZDKudAMel8X6e8VcGze5cke7IlnVhbmaVw9sXcUBZ6YV7X6JGWKC5lhFbjw
X-Gm-Gg: AZFdTZftaoMXQYdUa8zCUpb8Lg2Fro0UOHa6LBgYnHLsn4hF8khpIBzwgfQddTgZ51F
	DhWnYi6XUcaL2PmI4VoQlKxL7XoElM1BmoNOm6GTsuUf8bayxPFgDLIlav+S2BUHkrfyHcY2N2Z
	x8d44fyHX0ELJMoPCY3tmqPCgHewpFXL/0v3qnhbCR976rnrvhJCR6uZ7+IdrZhJWPi+AjGQPg2
	YGVwpGgPsvzU8+W7DJLWh8/Q2u/7KqAA28JG3IsGbHuuKMy4nePnQ0wdKKw4O57mopJdfdj8YZg
	wiijtpQwChKMvYWidrV+CHLdBaIqAPq1Ls0apHOVqRZ/c8JRf+aSugWCWI0Xgi53KZPpc7AJfhE
	mLc5Y9MTXxwuEGV7pwwWv7BfXAC8UbCw0AyNS4A89gmzVcRt8nji0Zjcv0nEaKci3m1kbgwK1Eg
	D46I33I4ZxZ28/JgT9uXo=
X-Received: by 2002:a05:6a21:3986:b0:42e:5291:1286 with SMTP id adf61e73a8af0-430de6efd87mr22853200637.65.1798612384110;
        Tue, 29 Dec 2026 22:33:04 -0800 (PST)
X-Received: by 2002:a05:6a21:3986:b0:42e:5291:1286 with SMTP id adf61e73a8af0-430de6efd87mr22853171637.65.1798612383584;
        Tue, 29 Dec 2026 22:33:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm23037014a12.23.2026.12.29.22.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:33:03 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 1/2] dt-bindings: arm: qcom: Add Nord "AD" SKU boards
Date: Wed, 30 Dec 2026 14:32:45 +0800
Message-ID: <20261230063246.2151156-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
References: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX7BXMxJqTZ77I
 okHFmGD3cvl+DbptHVoZdrdWf5iclPCBVW+JwDniUUwr6RWgo+F9puOE5dEC6CsrpaWbx4yeuPn
 NJHW9MRpm3dytRmh1RWjuRm415rvjOYwnuivdUnhO8WFAQWDgFXhGad3O78aH4JoZDnuUndsd/Q
 5MVLvfPRMOq/QX5upNb7EXsOqKaXuh4nGFHCpSqi81uuvUqy+0NnBKA/iMSWx4lBL4IzehkvxAP
 +TXsB5Vn1C9qEskYEoVLq4cA2AzZOv/KN5V332zQGYau8YQFK1brtrhK5ZFqCExwiMZh/mayoyG
 Y6EJ7+0m4axOSF88UyPGF6r1c4tvJsEu/+dlhszVFCeYFL9qLBGuryPRQ/v1GX2foVKXwEUso6K
 RsufYYXXKbm+bb2CBYHNbIZkCDoJnLNEHbLWSwYURw3l6GzJx/EClfRYlhszBM1rOiKQJO8Gq9f
 aQskTuXf3vtCekfFIfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX6ekLMIPJDDJN
 goViCkXiBQ9ruXwhKkXNL1gVcZwYNG/MGcnrnhf63UnWKHAqv2JDFv3xApR9ojWpNGSV4h6aRFr
 adTT+WvEO/gJyk7gcAIb2t5vxSZvPvg=
X-Proofpoint-GUID: simGVMrV2LInsBqJISjTvUapRwhIxXiQ
X-Proofpoint-ORIG-GUID: simGVMrV2LInsBqJISjTvUapRwhIxXiQ
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a5a1 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=vgxs_ViV84PJ_VZJSUoA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300025

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off and need a different DT than the full-feature parts. Both RRD and
Ride boards are shipped with AD parts.

Document distinct compatibles for the AD variants of the IQ10 RRD,
SA8797P Ride and SA8797P Ride Embedded boards, so that firmware and
boot loaders that select a DTB by compatible (e.g. systemd-stub) can
tell them apart from the full-feature boards.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..8c5b882a67aa 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -462,8 +462,11 @@ properties:
       - items:
           - enum:
               - qcom,iq10-rrd
+              - qcom,iq10-sku-ad-rrd
               - qcom,sa8797p-ride
               - qcom,sa8797p-ride-embedded
+              - qcom,sa8797p-sku-ad-ride
+              - qcom,sa8797p-sku-ad-ride-embedded
           - const: qcom,nord
 
       - description: Qualcomm Technologies, Inc. Robotics RB1
-- 
2.43.0

