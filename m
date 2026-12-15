Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360318;
	b=TFKnqPeV1E+N/UQYU6Q4A9S/fORDg6TXd27wkARnZ54+JQyxOYOp3AEaixvpB/AnA3AO
	 TPGCCeTMfpsGGoVxWCnefPI45izISZoRgxdZyK5IQhj90LtmQE1Vt0pjevCcpisRYkRMO
	 sYRFEscuTt5ImLFxLpgpiujeMlwSRGa/RSbXMyC8qdgVI+Y60NqN3wi03iwadTco936Vp
	 HLtqv9dWsa+dLy+VNLSOtqViTkyovUUkwnH4l87dbc13eeuA/JPngkUSkVMiUmIcQOv52
	 9x8Z+RLgfaDmjkTutKeA4C8TKMXtmZeivCq4n/HGSbHWwl+catu4Ir75+HV4vo0Y0Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
	b=IOB5sactWkzWaBcLaCt8l6qOuU2ZZWifjwpYt0E+FqeaJle5QZYqc2emwT6WKpShTehu
	 IILtaK/I/7hnLlvVsWLo4xVDqFcQLLyqCAWZ9WBBqo5RiacDeSw0yTaiXPSC9yNiniWqQ
	 HJZKt3QoEA0ohCAR1Vwy3Nb2mZECidJKoMCWqQ5QWBLWytlhQ+B8jvRP8em72D5jEm+bS
	 eFrcZLsX6tdz0tRD6tkLiwrK9MnynyIwdfynaMhV3kMlGpTxBaMK5fi1TJyD0LG0j3Kjd
	 Gb22VEOGNfX3J16V0mL+Oj6xccNSKSrLvIk9eHd4Jcsg1qsNUtkTiwy/q4/rWUHWJug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt7GyROe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7GzbOUw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FA4606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FA4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt7GyROe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7GzbOUw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwfLT2589881
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=; b=Jt7GyROe5LRT9ny7
	Su6VltpEHfyEIJRm54DENZxL7q6ZvP9+XBwuMreaNKkQlkPiHBMrg/AitqPkFtyZ
	Aw+XHOCoPFDXj1r8y+Y0zL7ELx/1INMRugjvYXzplNwtv1vnk0ckhrICTcN+0zAi
	u0FhXWqLjmulypQsSRylFJJSI3KbY/yBpntRhfbLorLqNcCulyongaZdlukdYdp+
	ToEi/LF+Mo7DwZQn6FM1Y21LNHsLnSrqFt90aYpVvgvVQUMLGcdZV7sD5n6GQmu6
	4KB9nNHdfoo0eMkb+h+sSkdoh9DywvmWHCGJzE4Z0oXq56YmxzgknGu+2DcHJizb
	13lFMQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy95vj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e6eed6e76so26296871cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360316; x=1797965116; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=X7GzbOUwzFsu6AAiohERec3KivxzkEAIh00Z2X4cf0elUl6lkQmjpvYxlSc3ZO1hy9
         kLGjUd1Nwgh4EjsHHh/4pZ+X+BWUBznUX6G3kyhe+A/Up2/7gYX8H/jlKY046Op7vuyP
         IpcRMNKNplHPIK+vENMZAYws5zsok1tYKzHjxVVP260MRTDeXSWl6AzZkzpNVTi8gWBd
         KYMZNd1jMhFrFNAD8Mbwkoyc16wgmyrYYzDbuOLhMDQTjFuNXwmDkspzoWSsS/oxZ6RW
         TShtDOl5h+xXhInoDyPrO/u+i+RMf0S0feAHdvb1ckppUJ9G+KakDFcEAzO8n0JAX8dK
         HOGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360316; x=1797965116;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=sAYiozE/OuBVVhOVYyzH4IidURGgeHnLI90g+Dbrz+IKg9K7YXr8Wc5A8gymjY5BBQ
         9/cB7fyWezqnK3ZTwkOJ6sM8t7BOSD2O1PmUigmlLe/I1txAstZCbXHfRnKSE0Q8J/Wj
         hLuIQ9iGqk9pn56MyN+zYq0GtASztkZ/fyl6RYsXr8hV6ErRPaJvatiBohsi+7XjCgR/
         N/CQytRRteMb9S3mTH+8AYc0uwICjHRYEcjXVr8coKnPLah+tKQmFSzWhi4tPezdV8Nf
         Nm83dgswxWO4maK6EwHpd7KX+MSkfF7llG2CSj5E7R4V3xkd95CLAw1+m5mIRu3GlOIg
         /n3A==
X-Forwarded-Encrypted: i=1; AL+hErHyuwuBplyRX7yR59P4WJbLGFGoZj2AlDTavjOMfkRkTXE/RKg6G3YKfTfBpk6fpRN9tBcq7qsgu3Bcw82p@vger.kernel.org
X-Gm-Message-State: AB4q+uEBcQiQQai5FjXPd7PorPzzS5EaDa70Xue4Z3A/tRlzLb1Yr0rN
	J0U1lwQwS/TxsUNbuzcMERCSIfnuu9ip1z1nRpkxqdVHFWaXaNS0cdUEXp0Fu7lFpZA+tDW6oCg
	rl2ki5luXLzfMpID0NFaFeQ0I/7BXVxZmMgvxC3evQG6m6rQFatglNsg9H/R3t8ShHrmd
X-Gm-Gg: AZFdTZc83qgFgt/s8Ho3LHvIWQAe5e0yWmP11m3KJVPlyf0q7+0OdEU3IAlq0beiAIm
	R7s6usUsEfGOGJyVpxAyw/GuK42yPTMbaANfRYfVaRGJOtZVpx1eXsTXV3ibD6brmkiF45iHZhO
	DIvhMXs1ijRGZ5ksPb8hXxrtOi5yIrzGQKVrw5wNs3bU7Wj5rSRposlznCvdZW2GP6hTeeqRxPy
	9Wv0x2sK1YjV14g+8WJWt7Wvfhzb3mFovIWli91ufOBR12bFNdBFpxXCSmD1VF9O7hsO1f7ZlaA
	q43fqN8NIdvXtDW+HFttAB7sMcm8lzkZ62+PVwXwwMqYneAPxstfocmtI9kzINGTgdi0ls1cvor
	WdIs8bYIcygp+b6NU8fLUX5CMqf4+Se1dfC+Vw+wCGyiGR5KEFuVFjbQUyKGMcfD4lcbKfOWUYt
	qZCr0tF6XX1EeQwhjwUdG8NvWDPAvK2O7jce/C6aP5G1KQwvRUrcLFWfH/xAHBTWI9STmI0ShB
X-Received: by 2002:a05:622a:a0b:b0:560:30fa:e400 with SMTP id d75a77b69052e-5603de02cc6mr3721691cf.58.1797360316088;
        Tue, 15 Dec 2026 10:45:16 -0800 (PST)
X-Received: by 2002:a05:622a:a0b:b0:560:30fa:e400 with SMTP id d75a77b69052e-5603de02cc6mr3720951cf.58.1797360315460;
        Tue, 15 Dec 2026 10:45:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:04 +0200
Subject: [PATCH v2 1/4] dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY
 as the ULPI child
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-1-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1374;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xeh7kvD92abomWgJN2AlWJfxHmc7n9JDbaL1aA4HrxE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq14RBGSftMWRQIVOvqEfUklOEHBxqzzLxZt
 Fy3U2LYHpSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtQAKCRCLPIo+Aiko
 1XgPB/9T64/CDHiPYdyYLqOmiqBeM1qBMyRqL2kAYxpYznJ242q7G2tzLch6LvOSrHX5yFVxAE0
 QNlvQZ7kKlfXxBx+00aGM+/TTZty0s8KREsCO2JAOEN2LiT5VF6VdrT3aHEZgHpkpCvGuvlQtAQ
 SbQZDUqKDnB09gFbfn+LsoowAFs5wVs3/0JzJx2iuX56gHCVq821IyixFfZ6AxqroYtuYE2CszI
 xGet7N5K2t2ZD66uInBy02a+J+Qi1GqKAHSV8NOI2BgA0A+ya4aJiaBXyKJTAC8v+vE0a70X+gi
 iCF08J/sSw4dyi2M58PanoELTf0I0lERWcq2QK6S7ZSGAwjF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b218abc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=PYw3GZkS7KwsNStVb70A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 47segABTMeFDlYWXoupXbbfZlhm2pLjv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXwrz8MI3cKaAv
 MJMaQL2yjhX0abQ4WoJsLRuWG0DOieeBLmlfyIaGftUj1u8ECC8M6LcjoihFb65DnvMmQ3AUUU6
 FFFoHNvPbILKNF1LuriQ7j7wxffmJR9+4AjadZICadenPAHtK1QjKsjPrHSAMUhLIOH/iweagnt
 D5mbgpbe1fgJdC6UfzJ3JVkqptw+lyHjGL9zB6xS0pLMq5oGbOJMPwAKuWWo/H4oBvsUmGokRJr
 ZSupRtWwpVr0NVmeo3cq4ER/MVdPEHP96Xpu5Q8vfu558NDRv/JCCcZd58FVdPuAzNluyXlxybH
 a/DpRq4cwa8iuCLupb0XSfituCxMxTqtrCBwQHAZTk1GRIBRTZTaFD1JlytEoX/BLNHsZkPwZJQ
 Xb/9MHy36kDhJTQVZdDGH4LToINCq2hniA5gaRplAbN1GG3l56TOMTLZLr2JDK61rBAvH5CmWkr
 M611LZ0RAg/ApasiKSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX5CFx0S/6er7+
 H0M0KxBwxYwGuYHlCUZ1nZqPzTPL9P4J9aicWEI45zzNZIo24ARklBWMtv+e1ncQKkQRUDesmz5
 xIuxKMYohPeNt8045PVfSFxS0oGla0U=
X-Proofpoint-GUID: 47segABTMeFDlYWXoupXbbfZlhm2pLjv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

The Qualcomm HSIC USB PHY (qcom,usb-hsic-phy.yaml) is a ULPI device: its
driver is a ulpi_driver, so the PHY node must be a child of the chipidea
controller's ulpi node. The ci-hdrc-usb2 schema however hard-codes the
ULPI phy child to the qcom,usb-hs-phy.yaml schema, so any HSIC
controller instance fails validation with bogus clock/reset/compatible
errors.

Allow the ULPI phy child node to match either the HS PHY or the HSIC
PHY schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 18f828e4d6df..54c8fd070b12 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -83,7 +83,9 @@ properties:
       "^phy(-[0-9])?$":
         description: The phy child node for Qcom chips.
         type: object
-        $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+        oneOf:
+          - $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+          - $ref: /schemas/phy/qcom,usb-hsic-phy.yaml
 
 required:
   - compatible

-- 
2.47.3

