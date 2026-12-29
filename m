Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548105;
	b=rpnq2l8WCQMAtwRuLQ5AhQLT0RIsxaDId0ilG/BwT8jXBaq4G27Wa7T0Lc3qMzXE+CZT
	 0zsvCakNBbJD1w+yx4bgWzZ2ktQ/vFm5bskw2sfNxioW2DRCZVJcV7MFs1hXDESZSges7
	 Xvxq143VazPtWt0d2AHIAPM2QNIUGhFRr/qf/lQgBVxwKWUjX3sm60vZ93yI9dRp4ZSkM
	 LZQbsbgEg1JfNJBe0fcVAFpJN0vNiFM2y0QxUTzLMWldf2PeqAuEuaXasHyKKGmjSsxtX
	 B6/S8CxjGvmDhfDUUOKqOE0vZQ4fslWuqS0F4Xf6LSyexUbiJkSVZruRvCBDjCW9FaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=OaHa1PKqRodfBhyp2V2D7L2+XG3LNzRN1fU7kRCx5qslJBjpOYWv2tbZwrqhIS9vLPmO
	 fKFUVIbMeg9sZD8tD9Cg6nYVmBS5W5kJJuiNVndAUanZFYYsJNSgqEFqTDbnYAySFVhdf
	 AZqnIZb9X0dFVi/X6Oia0S7HB+QAramfyIlIDJvqETOKs4xbSYGVsTP/7PuiLe9ri9zYs
	 cZGFhCc+CuOkkiqqXnKLF0F5ke+EK45/XM+XrQ3l7Cdg9/uMVchvzVedhhqk1bROLRYkM
	 AGEUfyyIsE0qhgEZ3VtlW78skDGcci83NpDjng9Nmr2ZLOVpCZ0NWK4fTROdigaB7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz5XJByv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0143E606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0143E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz5XJByv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBks0V834930
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:41:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=BfzfNchDEyPqqnrb
	X78LZ4PVTJVzKfakNZcWYkrwAuQmFFxUKC5Wa6R7FqLS32rcZHmiV5dbXlIX+Vwz
	yBZ6mG0UtdPYeYFH9OFjJ09y4S1fdA74JDI3g3jI+Mz2cIK1CnEyyWj1JoDP+rrC
	lW1gH1KDCpOaMAEwCo32MR2rc7kdi9m+aGa6QuUv1GWNgcs0oDqrGVgJgZ8BR4sN
	DqLlZ/Ksf3BiurPAOy3QUJ61ETGz8y0bfNaKN9wwj89aeNUTvxt76atw0cIfwpnk
	WF/SdCaxzInaDTENfMkgBumcDLsW8Pi45Z7Ox9DCEyOwMFOud56TtY057bTaEEQK
	HnphIw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2xcm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:41:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso6109916a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548102; x=1799152902; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=Iz5XJByvOLPl7WsPqkQ362wVxfxug8Tx9dVAkDd8VAKnJWVhvL7Ym46dp51dtf7xVB
         UmlwiXltjgJTfagL0VqRbcAA+mXDQOAa9u0LuiVD73AA2+pLbDQpxS3Qt3LT7i1lRs0q
         ZnvAiA+3Md3Q1sJMZDFba//s8QUBQwWudKQRFTBkNQs11KNCsvOw4/lONiM6Ub16XALR
         gPVsKXY/tTgrJ5N5TYnCP2nZfsIm/4U9Xmw2qBv0yU8OphjxG79E+U0odIqsfvTAMbIJ
         yiT+5Uges2TpQ4Cg3DlZ36EXTnwxcv4HJhbPs3wVgOgYytyRHPu2h+6Rfkoqwb6i9utg
         dHYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548102; x=1799152902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=lXMxUomJuE9kXEAa5C74FFb/I7k9gHguaaeta3n1071ync+yNfGbIfkEUjPQL3BFzY
         iVolw3dlNYm090QE6IHjXtzTSZBsAyqaOkx/ml/jTe13+tpLAWBJ1JZVUSBWGM5a34XQ
         qmHfXJIa9yalvxLOZVIEr5rciuu6KSVI9TVRztC0XSLlMmeUBOe6IF55uSqKieD8CL+A
         mFJYtmI+noQnJQqrwIirOyZjRkv2rKwoY1k4utSjNORm/QLSYVItnbvj131XybyI5c0w
         Aqu/RGdBeEzyK+2sHaM1a3qoIc1j0HJwudXgfZ4jqD0VVpXexUS3RaFCqIj7Eu432H49
         TVlA==
X-Forwarded-Encrypted: i=1; AL+hErETVkjFnpU0tS7iVgzsRWVuYIjl1oh+F+071WjgR7dBAihdSRhfPax2APMVpTLe8L7zsqyTgI9TyFrjQrA5@vger.kernel.org
X-Gm-Message-State: AB4q+uFNo7pVLAaaCfQ/GfHm+76AYNlMu1ZEnedsV0vWSyMavHu/UZYY
	cSbntn4uf2F9y6thhREkuBCO78nWxZQQZOpiadxDRGy5usAnvrEjjyxis13CKo0g514Ukb7XU6q
	JT/TH+7QKXhQ8EsmJfrC3yN/sZgta6nMXDBhnxK00/xWd8i0I30tvP27IhWsbYmFueYyt
X-Gm-Gg: AZFdTZc68udN7O801vEEq/d/rHGbapCOI5YklcaNIT0O+T/yXk86VyD/1GXeW6bt1kO
	zM/inysNR49QXlu7pVryqFFeetPbTBwbffhjCcc4vObNGWq32uweQ/5v8kJz1EaSWnJEKFLnWiO
	x7QBfXrVUvnuL625KeoOZX0JXnLE8VNxhScKzV46z0hGhI7b55szOgvIS6j5xnxmFPM5HuDUh8F
	0ZC49gmR3L8f4k6gdgUBKay7hFoyqxx7YCV/srj2aJQOiCOEOYzji/UxeXkp6DrGsXRMqoebngk
	U2azZiLpTBaxxEG8xwMk0ONRaKh+iafVvDSMcpZpUjhYEWiT7//buK1n26LsrNpiJm5rkbCPsJy
	95HNO7TP1HauI+JW629rYT6Qpdqev6QQofaYOwRVpn8xhISqiJ81CbiR276twV582BCk1kKzf0G
	NW4vuuYuJB6FRK8w==
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981271a91.47.1798548102201;
        Tue, 29 Dec 2026 04:41:42 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981244a91.47.1798548101689;
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:25 +0530
Subject: [PATCH v10 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261229-pm8010_i2c_support-v10-1-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=aqEIBxHPMzkQUaJWjJ6SpxDr+aIgOTav13bZsFWE6lxi6Y3Dp7U7DaS/ziHKHZzWW9ECGgBJh
 QQP1qC02ctvCboSDR8bKUz68rdXs6Z5FbK/1A6HsLzdbJBd9ql8ZRJz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX2xr/mC9ZgvTU
 rQOsmQKqfRaUEDxcMBWYLQxt+c4PwECi1tBBQ+/XtGt8COdx3HFNOQqQ9t0E8Lg5LWFtY6tD7Zc
 mNOwIVE6EUprX7/wm5in13lVemMjA+8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX/orj1GFezMJp
 g44K3bX7+TW34lOFSy3rq9f+sbybVAJA9wCLP4u2p4UIyXSv4GFZ5bVjc2tKN01R0poF6qglbYa
 YAtwnU8C4BHxPt5HhBEjdGwGWXTYR+T6wrvnxBIKnq6gqQfDzuNWeuHScZHMVx+jMOAe5Ux2w4a
 wzbGOrFCfA08dVWmhYi+qko+23Jeb8bCpTvONfGuPN6U7kfTJ15KzAgTNNBaCOQBQ+PQ6csIaUf
 xlMhk0iFD4Thu1+iS/nJzFOOJr0rYZ2LK5ckHCaanW/7lhdZh5wobScUpRpV/oU/KNzTqeY7uJw
 CA21HgRBqG7+tDZCDzEIpmE+y7I5W7Vp9usRr4RrTDGvxPCTpWTvZn2/T3G9r+PE8UoaAldjsoj
 d2NadXbEl83pv5rCZkNY1VYZjGUFkuh5BdnMzsRy1oHDJ4T3swfhF4B73QuN8MQL2iF+L+flLLt
 GA/5pF2xa0R2hBzVVdw==
X-Proofpoint-GUID: Xd51fZzPY0Esn5F1_qVzKV76lxE77njp
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33aa87 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: Xd51fZzPY0Esn5F1_qVzKV76lxE77njp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

