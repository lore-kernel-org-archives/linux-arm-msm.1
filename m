Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263028;
	b=kslL4jLJtGn0hYJR9Yk0T8YHgS46WEg5kQl3vC1jAgNp+fuyy3VdXqBUWS9dv2uuIuBh
	 Dv1jpKCw2UQqgWQ+21LD9k+zDDUARUCI3pN889mqhBA4evcir1rHuhPpgIalkGdQi88o4
	 +J5ojxmpoOz66CpcAoa+DyC/QuaXZeuA/MzPlRMrNx7zSWLQ8FgQpEVFU1asBJiizWRGB
	 74kAMisEpX+l6S2fHromas31nNBe6m1aZRg8KBTCMeynnTTueULj+8EWF1aJDGCEBYRtN
	 S59gmeeUx848CI64Nfgv+DImAlxgW5K+s0qpcU2wXyyvNW5p1hfCZpRH4G9i6JHEpiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
	b=Hk24wuT5BS+YkWOhppF9dM9lbmOMR8jthSfVI3inq7QSEW44MYrU/ont1tCX3dz3Ng0H
	 dfHvLK9+KAdJcLJmEsjc40cB93rVHke5SOPNa+tM7nqfuFwNcDBFDpfg//LU66Oxe8NLa
	 uFPQai9/M9meRO6I7wvb4+vqcoGYiowjYjlHX+0cHnjbQ9ySWDu/1613DT1vW6IbFNQfv
	 9vniEGHhAmFRkOGBG3FytBVE6RzOIjv3Gq5jO8UI4cK+Td5iyem10MTMXSimntGkpGwD/
	 AR0fzNYX+EJoOLWfofkS6GYVHVDMHMpTiQu+CEY9X6+pgCLbCwVNIyEb5oq+waDnUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpFHZV6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jtt4gWsz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B48606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B48606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpFHZV6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jtt4gWsz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxFR1132270
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=; b=bpFHZV6sVTCBbxzl
	T1BBmKA4Yvh1GSXcQhqd7vJyJBmOdemqRc44NnXsPKmT7+H/pe8P2ZNhLd2PbIy2
	Md8dLi5GvK4PlD3aIuZ2vVJ4gQu5oSq/p6aUXKSlEALPLjbtCHInyyMedi6+VFSO
	qHrTggpxAYYBP0rCcGIFxe12yzNqbHT7Rx3RwzIKXHhleTwYWroadYjYqju2AumA
	1qfutiCaoS05fKsDxApZvj1jtR7l4ZISMr58TP8RxEaexaeS51Bpw0u+484BVJxb
	l9Thcsf02cYXnsJGkvpqTSnKenzfUyqt5sed9pUy6ntj6Fl48UtHlKkXq8F7Ihf9
	f2doaQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphmpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db39149cc5so640895137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263026; x=1797867826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
        b=Jtt4gWsz9bs7XvQQf/o0OGZnM7jV3HO0i/DaFpMSh2kXYDU66HfYhvIlP67AM7+sI3
         Bt6f48bkxT6MLaI9mPZ9qKeEUz2cDgu58DfMTcpEvReCl2Gzy6imLb0Wp5oFAKGAGAWr
         O1Xs+ipGfk1XKvyKkLmqz6hfQaVbvamQ+fFMbG/Cqa7oz9AmSCWjWG4bBZibNT48L23Y
         3moQIT1s+swnb/yoitZO9eOmrAVgtbOgYzyMRk2lZl970D84IMpnTINguj25iCY/aSuR
         sv7fEAgZWV8OJkxKzG19h9QXBg3V3UMpHEbt/w2YeJQB5QZbkyCLkhXFy7YoyDhjwn+T
         QnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263026; x=1797867826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
        b=tfEs83l40c8JVolNo1F+N0D3Wpu3burIH3aj7hI6g3Ao+SzxHsRIkApRIQh+AbdUeP
         RSJ5A127UefGpbm5MqwVp9LtsfgJt0q0CshLQ3za1sNIiFekTX5JtNt/gG+RVeF1dSb7
         quq5EW4woiDN5v4HL9x/EcAdsMIqqO07nflbKRE1aE3KlvyxOAzmvQzvkmAcGJG5aLJT
         wUAa4gPRG/6rf8okrHs4V4bcAs/x3BBjT1QRvKcs65zLpKkAEa9AlcKG4a4Vy43nl/ye
         yiVuF9717LDkgCZctBpJRaI2RjktZO/STpp8XJzGA2KH5cmmR9lj1xO1P4r4X0xPQ6tm
         1q+w==
X-Forwarded-Encrypted: i=1; AL+hErFz/x8/v+Vn/Qr4UvacAahtrY6p6PGzT3NRUldxwFIuIhWwEgwFoHAKvYdQ5HCvhtPC7WMCMzekjLkUdwzm@vger.kernel.org
X-Gm-Message-State: AB4q+uHmnIKJ1Fuop7QHKuqpM0/OYyIL7hSmuWDepVVp4iLdlT2ejWJo
	8Bxi7PQUTDL0wGrJhF3KI0n6AO2ZEk6WOqCO7YCtb+mQhHUAlNQdfZbBzMTarcWKfyEthK6ON/p
	yPSpwDX+wP3oBsN4DC3XK3ObedSUmX+38ZZp7G9TGcm5t2P1jrkodl+jbDOqQ8y1w+Gjc
X-Gm-Gg: AZFdTZcL2vjuW3X+MxVni5rZbE6846bztPcXrTFxto6UH4gxod/JdBveJpmbLXpwKeR
	8bkPBY5E15uegcAExE77PbejbeCWliVip3KrqLb1QNK4lPYL1E8Wmcqn+JrOo1wPaj/o+iStiK7
	fVEJbN5gcir9P/LkuM/htgYDQ3yS1/EBjB0AlhrNMSFPaPzafHc8RVemKLNmtwDQE8DkwzCVoh9
	RSwA/FcCSkqFmqSVy8hJ5UOLfueGqxg1vDdqS815hJT+Uf70CMK2pPqDMM5XKV8Bf9JexpuXAUe
	5fW+0VC7ACoI1qcrShfEbilviE5dc3nqO6DYxhk9ZsW5MhzFoyMd9M5MG8OujvHqdDW/Q7eDJ0c
	DKZcfHzTFDtrfm/lZJyrA4F8qoqEY3weBllaw7X1Fe7a1OCLCA0FkFAt54TIxJwf3XS1w6duvTA
	5Fo2cg7zdvHQ6/R3vp558lfjGZw0t5FDGClwXeSASUSudMO4mvMhtCc6d/NZB8Dirl3xvmcvhEf
	A==
X-Received: by 2002:a05:6102:cd1:b0:7db:1828:d62d with SMTP id ada2fe7eead31-7db88c9e9ffmr3284764137.9.1797263026392;
        Mon, 14 Dec 2026 07:43:46 -0800 (PST)
X-Received: by 2002:a05:6102:cd1:b0:7db:1828:d62d with SMTP id ada2fe7eead31-7db88c9e9ffmr3284755137.9.1797263025836;
        Mon, 14 Dec 2026 07:43:45 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:43:39 +0100
Subject: [PATCH 1/2] dt-bindings: usb: cypress,cypd4226: document the
 cypd6239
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
Message-Id: <20261214-seca-usb-v1-1-f96855d06256@oss.qualcomm.com>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1893;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=0AAwt4xMkEqWOrlVRAcM+7ncPbWGMmzXWBRtmmFEiUQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tgMukLbuVyUZKd7eSKqKMbAC8qTgr6eTk3
 efJHaTTiN6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 wyFcEACnLzuEbgK2Fk3mp+6U1oNtdHNQoDYv/bw9HHypTuR1if/h4gU8lsMZZNZVOi8BDco1YfC
 WbycQ4+pR86EKsRZuTL9cPwWCDCMgfZqM3xU/haFFiO3CZ5BgEccG7DyrCu8V1G66jtqOt1Xtny
 DcIBepZAa+lx99kXVZnboBa1gNIVEGL3A3iuGMcAuR+cid/TuguUK9HzP0kmAywsy1Yu2uSFNAy
 lXLLNoJH5sN/3ttoDBTWn0qMJccm9v7tlgkouETL4AlKTwYvH1u/I4z8UsYFp8zxXJJ8Fopezvc
 jT1YwjDjYsBskt0jl2NLG+W8TofkTX4trwSsnFqTOMPETmpcw6SYzJKm3CK3oEOVkFuzppLaCKP
 hgvTL+OyyU4iE1uATCekOqAmTz/LUG4LwBfwSHyqvGybpMnQgtR0uB6kLrge/0WbkcZCbJfxY8G
 a7MM90TU2yRdbcL75/Gpacorw56haxigl6VP+zNA4qtLUTprNiqjYoUQT/Uv0NToYNOoCiP176F
 Xzi4dWQHCCOm87qtGYwP3Dyq30H+vm+6ZYRF8ji6V11Yuis7A7xujV0xr8OkXXQjxRupQdJ/gFK
 uCFqlRLBHxZHOn/0zjKB4jjZQcrsoh0gKtPdeQXXobyseuABN3lcE71gd892zkQKdkmmAmMpCdY
 Me4gFHc7qJ/rDTg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX/dTynoQT/8vA
 HYACfa0CRtyxRD2iRJAM8eetnRKGAjLjCoD62zMj8pVCm4RDTKRDfTWgXJpmOvCVabkECn7nPzu
 JH3A3Ly8Oo6Ku9qP624hG3BtCxGH8cr8jkk6FaMUbUjwpX3+dc8+8GbvHPY69/DxfTVYKRQHyNC
 UC8c/X2NSpOTppDd7PbO/1KJ35oLqYtmoQyh7ZdQIqzEcq3FJP3AnbFo/Zbv+LsTumwurBfX5Os
 ICmtoeJOZ4RvqKyqTmmcH0hIamcpuyVmGm5UBeazl3Xtm0IroDqhokHRv0zXjh+9QtBycEaGa5F
 DqYg49HaDRb/Kl5DiV3rMs3cx7FUn0M0/NSZKuQ+weZ2aeO3Y7brF4oLZnKg6ZvecnW1XFdEdBV
 fSZUT8fgKeH7cxC/0THELnF6bFwhrs7ECYm9MJFCz+R/04aeJYea+DdhQkKCz/eYD+Jz9zDmHhm
 YvVIDz2GxWS1jdo5XuQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b200eb3 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=Ikd4Dj_1AAAA:8 a=Z_-nxPJ8pOV4sKx3yhUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: aG7po8PD-gkL6wA-_XyLKcgJmiph2fT3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXzqEuNNCGh7a0
 3bGQOTTlHMR9vYWfpIajbhYv35z4HVDSb3Q4O9zv2bXL3X3bJqxktrv/dn7AQ9Y2snnMzLqRhXz
 Q8V/FmEel591bXCjQkIgZ0PKspH+gtk=
X-Proofpoint-GUID: aG7po8PD-gkL6wA-_XyLKcgJmiph2fT3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

The CYPD6239 is a dual-port EZ-PD CCG6_CFP Type-C PD controller found on
the Seca Ride board. It shares its host interface with the cypd6129 but
s not documented.

Add it with the cypd6129 fallback, like the cypd6229.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
index d923ef82ecfaaee8e8a81ec756a06f61b8e7cf64..4e6b9ac32864a49feed193e199a6ca1a20c78e58 100644
--- a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
+++ b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
@@ -4,16 +4,16 @@
 $id: http://devicetree.org/schemas/usb/cypress,cypd4226.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Cypress cypd4226/cypd6129/cypd6229 Type-C Controller
+title: Cypress cypd4226/cypd6129/cypd6229/cypd6239 Type-C Controller
 
 maintainers:
   - Wayne Chang <waynec@nvidia.com>
   - Akash Kumar <akash.kumar@oss.qualcomm.com>
 
 description:
-  The Cypress cypd4226 is a dual Type-C controller, and the cypd6129 and
-  cypd6229 are dual Type-C PD controllers. All are controlled via an I2C
-  interface.
+  The Cypress cypd4226 is a dual Type-C controller, and the cypd6129,
+  cypd6229 and cypd6239 are Type-C PD controllers. All are controlled via an
+  I2C interface.
 
 properties:
   compatible:
@@ -21,7 +21,9 @@ properties:
       - const: cypress,cypd4226
       - const: cypress,cypd6129
       - items:
-          - const: cypress,cypd6229
+          - enum:
+              - cypress,cypd6229
+              - cypress,cypd6239
           - const: cypress,cypd6129
 
   '#address-cells':

-- 
2.47.3

