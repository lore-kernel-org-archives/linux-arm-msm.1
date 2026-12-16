Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380790;
	b=LaA/LhYIwbnuOYIrfmp/H7AgG3cW660HMmtWAOoCbrr+YKBjKVBbe1SfLnuajj/AORxi
	 vm/U0tD0hmgUfXUPmv4+YU+BbKkpC6xf92/gPSSJXTISnjB3b+YNZjp1/IwzOx0K0ogaJ
	 wusK6fLGOrOvbfRaRo+lXEMkwVVSxPQXRYiCT+PMNqB9Q1h81BujYJxfCxsEO/Xqz8v8h
	 tPTA4vUm1aYyATL5z/MGpmXB8caBksPG+walMx2g2Zhpc4E2ST0dbC6s9Zw50x5lEiXuG
	 PdawAQqSXiHfVyD8PW5LN0MXENe/Wlo9ybCU0DyzBxtCitXng8ybmWFvS2kowURhpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
	b=MFhi8Z4+Cm7jxNcQ6sQ2ohvm50JKaYGhBbAzaYVpbq4Bwi5lMpjWUYpykMrsu6iVbdkb
	 v0/wfUiuBCvvDHF8xpvvH4B+FFDbphKN15Rba38gU+hiCKkbJGnig+Y5NgTWOVdNxgN5+
	 9wRN5XRSvQC1kyXaZiIg6Sodu4nyV2WgZaL0LyvkexkM0A5pIucGqq+DKoFsaW6XW+b4N
	 zTybzRkldx8jRTuSB8iqbcp+dBPBdONKKnPJrs05pEWYH1/5eXQL8GbqXUPHx0SqNNH4v
	 thpf3Ar3G/cqKJDmiPTp0bxSvFlarBadOQuKG5dscW0mLJeArr5zCZcWdPgufpJ+Fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7PNPHoc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Dvjp4R/K";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3704606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3704606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7PNPHoc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dvjp4R/K
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGr9d2376153
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=; b=I7PNPHocD7ex8VFV
	W5PFQLfpQwoFsgNx81vlrTaMlp3X8ZBIDjETvtbemR2g1gNYlYm4RU1ICVDAmh9h
	vvNZW6rHddOl/x4HrfEalcvecaQJcmF15lhg2tHUKP2SGY1E8+JQWGqfULiuOG4l
	pot+2KwAqr+ju3ZwwkLyVE/RsZe29exSpnvwz8ziUMmtwoprWcvMRfSdmtKRJlms
	bdp+dSyGNZ3izT+Hg81f85p5TZfhz+QXT9NBpQO0vdAZaR1sjNNlEJTVNlLhbent
	oWWQo9n7llclTgNOiZ3WiyjzlLZ/xQ39g6daMbaF1e8qu81QZ3KE6lM9eTbv22XS
	+IG8yg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12uw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so16695901cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380788; x=1797985588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
        b=Dvjp4R/Kpj3Ljyh5Ui51J5jvZlyiMhlBuYIjm1E/G6knpxoIAz8HJPaVgWliuQIhMX
         ueR9SXNg7je/ocWty9foZlsB7f98tEZzMxS9EtDllePnTKnBdKEnB/URYpEbLYxSO4Av
         R1dZfH92VhjSjOxDWRTkYddkmInQYKXmYYS7/Nyrn4cRYBykns1vnWlgk6yP7G3oCO9N
         09vNt5AUiwXUtCtpM/duv/MgGS3BfcnEQHuvgMMvRz9VPnmV0Qd6WGR6ZR/HBFN3oEIA
         3jWs7i3OG0aFXwIq+9abDSDhEkHg20H2sqGV106dANqUadpdtduWKxAvvulZZ3FNLRnG
         Lf9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380788; x=1797985588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
        b=tlE/x0qAqvD54FhUN6vkhHxSeSX1cZunoyyLL6Q5hZIMtHJwVIXLIoe0fQPu5QSCtD
         IGOmmznH1ZWTVrpyN+5ZpwzuoW0CjdL6mMvq+/9HudwrQgC15RpFkIZPg0ocGyrTjslw
         sEiNUk7Pyf+w1ufxBa/gMENFK+1+12ViAyU6dTQEiB4DkDV0r8CD7G2RJIWd6XAkXezk
         l5uj+jrZ4YmdG8ms80MNlK5l4dCZI9K1EoZJTMinSxcfUHKOYhBGLMVNDGSmvOSkRv+7
         Cdd4pKOO1Av5yD9VXV1S7Os1GeWI3IfYN/qCjfmDrQ4Y53tEcN13b2Y6Y+KOG5c0niDQ
         AlkA==
X-Gm-Message-State: AB4q+uHUDvTQquq/AG76WP+BNUSoqTfQTX+Supb4TMjWkfWXSryJ3tle
	ubOh6s2/Qq9cLzvG3mfDg12DcqJHoSOdTsLSW2nYyjXaPWLMMV33ehc8y1zchlL3Ksi/Qo2YiCL
	Sawgpt/K89N5WRB8ezydkFXHxEnUA/uEOrNwBp+ZNFNHud0LVj6XB7bfibespDJN1YrzI
X-Gm-Gg: AZFdTZet60MKBQ4q0XVTbWfn3S2lac+ZaAPSxIuy4u4FyHasJD0JxT7zq9o4SXS46Lk
	eESKStTD1XPsdx7sAWCF/WALs9R8m97Owj8MAG/Czx3DSCC5Nk27RJ8QGNX1BVkh111uWwCc17l
	rMz8BTk+JbLd3eXW4nKIPj9F3BDgTHwQwKpj4weuYW2M2TlQNKN5qt0UcJLfvo1E1LzNLn6vaQ+
	nQkQdO4i3AMNWPnnTLBWZHmrtbQiQ9dZvoaf63W2XiDwAG4TTh8Azp7dhVYdh825A6RrST6c9Qy
	ko0m/DmvpbiTqhMp4oIVWqqD5q/6y91tinUMb5VBqbc/3b/Y3FR1E+24MBG83hnrq2Vg0dLZZBQ
	UlTsQYgXqkDn5FMRrpAtjcVzKfP86byoRID0CX5NXzr3+VtaegBdrB33SZebd2Mo7Jk1MiSsf94
	g4MvN7ao3boPWxVJ8eSUZ4BEFCdDOeT74wlsNgMApYBigk2S4xsuXhxCsj4+gYxT5saU0cuNM9
X-Received: by 2002:a05:622a:7892:b0:536:6383:577f with SMTP id d75a77b69052e-5603ff99043mr6255341cf.64.1797380787989;
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
X-Received: by 2002:a05:622a:7892:b0:536:6383:577f with SMTP id d75a77b69052e-5603ff99043mr6255071cf.64.1797380787511;
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:09 +0200
Subject: [PATCH v3 02/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add
 the MSM8974 supplies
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
Message-Id: <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1527;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yojOW2tqB+aFTQMKtapqnxJozv/57DuZZAcGm2eFRbU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqlLrWPyFR7v8R80NAotU5WNwe1B34LRjG3y
 ROGkxb7sVCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapQAKCRCLPIo+Aiko
 1X+lB/wLWU63qgLsbQTBu5fqaITnZIMXGEaI7Mbh3FNrrEF2RzDT8vtV86bKihpQybs4Z/Of3En
 g5jVHWdyjPEHXvOQiVtZznoQDKdoVDMS2JHnKTztL0iYH5wcj/3EVuWXNBY57sj9qudkWlB1yde
 G+u5o8A38SeQfdRQV60wPV7W5MymXGgFgeRsThD/7xbZSj+oa1g5wjaoEJHtzk+m35SBsr2Qrfg
 nB07ZZbzSPGlOe0h/XvKtpupB+Kh+RTQfC7UJ9uJ2WiiUcVJSii6mN298oU9v26fphPX1/r7v1m
 lJaWqdky0G/+8ucYynL+d4cMRvKYZtzN+IuNb3nl2K9/UZjw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: NvZkjDHsM6pxAkNg3ekWtomfGdJ1XKk9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7c+2FJQpoS0W
 sqg/nI2ZzqLwLWNv/yFTtOfdONvUxsmvzYH5M5s38J9X+J31CkRo4ewuI6hi/m8uu20oAk1Cus4
 h6g6df6JFL5U0BTG1AI66oYwcHMgtBRCrcA10AzihqjV+apPZpdWNz/kWwonX4jFaJMkAIl6k3K
 DmEklVzRoVHkmzVx0K71FLwIH452PZh5D9r5XQc6bKKCWV2F9P+dZAtcAnMweqqo/UYpYImRF4F
 ASw8mLryOX6ZjKWbiTSBYZSoUfbPTMGCkJTRsJQTZJabUvqyIw1ihQhYvd2tRuqYAJWhkZT8Hcz
 zO7peD7sy5OLaJ7xK5LqOs8lQz0blNAeHNx5oHuKH6DkxHPt7j4ux3I6L9lK7FlGhTzQhnV4B/C
 4e/TNc0HMrlj14TCcFW2JHVHHJtEoUv7nDUAcWe4K28v0QODR0lfFYdl0xnSp7/nw1g3czLZ4w4
 DMM4q7rYD1UqB2NrpUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXy2INykcAGH2v
 IuqrgZ9+zg5PBBS0UkU1R2OOnR9yoqh/1OcGp/iQPBwp48mhqub5NbZ66wLXAnsTgIp4jGOi/zh
 UyYzxCwVXT+kGyUlJhx4IsoQbqaOcSA=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dab5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=AUoWcYD8bdyrgLh9QFAA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: NvZkjDHsM6pxAkNg3ekWtomfGdJ1XKk9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 HS PHY is powered from the 1.8 V and 3.3 V analog rails
supplied by the PMIC regulators, but the binding has no way to describe
them, leaving the PHY to rely on other users keeping these rails on.

Add the supplies, required for MSM8974. The IPQ806x PHY rails are not
software-controlled, so do not allow them there.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml        | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index de6f94997d5e..6e6ed9734d96 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
@@ -36,6 +36,12 @@ properties:
       - const: ref
       - const: xo
 
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
+  vdda3p3-supply:
+    description: 3.3 V analog supply
+
 required:
   - compatible
   - "#phy-cells"
@@ -43,6 +49,20 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-hs
+    then:
+      required:
+        - vdda1p8-supply
+        - vdda3p3-supply
+    else:
+      properties:
+        vdda1p8-supply: false
+        vdda3p3-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

