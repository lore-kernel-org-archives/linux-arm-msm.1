Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999547;
	b=NbJVajLAS5n9m56iWU/ditXi6zuBAnPkA9f9KFybWny67XpDZhP+7dlRs1smPKmInRJY
	 sWuR5PwC2ezEk2cXKzHRRHvHJo8EbvmMrC0ZbN8qtNUxs43qF+OgjYxP/x94H5ftOjaVr
	 ZlxCu4B5DtTyrgNOhoIfa4mf4/pvKM/FtQDls+e4dPwJz4+bBCkusSB/NXzzT04og7spu
	 twB8LOAK8jQz3x+S82x5j05nJM5Ntlfdmt3FvHHo5kz/zGv5dYENoBXqN5mrPmrntx9Zz
	 TM35QNjInyuSu9TVw9mIl2LUTBI0BnwSnbUKi0gkH0bx7TxMyvgTy+JhZ+fp3RYixCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
	b=0jDG3taRxmiiEidEQLfXVEHg9HPo77V1Ldt2DGFhW5UKRfnl5ZQiRqJlz0TnTWH9bGLW
	 UsADSBpdUkaWXRvmKVYX399j93sXqBHk4K9d5JVzlOZIirWayWhIh6y8W8LPvEw9e7vas
	 6rgzKHj9rYK6Eb/3HiXzi3xM0PDL8K3B3fpjV+P+/xZomhcuKBFMiqCfXCqIkYZDxMQGV
	 FyqLLZBFZQpN38ngxtCoW9QBKNdBSTST53ZJVu8MbaYFRIJ2sV1naSVjrZgS2m12Pqqtt
	 CLYFI/BTbjWKuj06WVGOq3RuA22qqj/tLbK31mtpz4XR+U6mwlwHWXpF1ph9PMEPRCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+qqTotx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlMzhfue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1D0606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+qqTotx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlMzhfue
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDoj3115233
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HPxeH6PjhZ7PyA3Y3nh36F
	z406+Kmu73bAzpUp9DNeI=; b=C+qqTotxUEUZAjFLrjC8kb5toCrPUkEFvKAHJl
	87VUbFqIt1k5ztqyV6PaWDIDOv++6RFiwHxicWKyiJ2z42Yuwlrc5Kzw3hhPYcs8
	eKkvwknDj3WyBEAyvYfLvCtNXhZUQ8TaRpHfK7OeeVHYjfsftVprQA7mDMAbZFWf
	Ge9Xf2ObAeZpqkWmBmX2TnLtuAneLGKcN6BNShosWHaFExEncQ+KApCFon/8wbw0
	15vqc3YsLeyil6RQILXyOLHBRw7OnCBbADegFyF0jfCijfLVBF/syvKlPMZNLON/
	2KjmY4vhv3MA0OSueHttekt7YodgNHKT5uN23lRWTbYFjAGg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htkbx2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:32:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1470fce41so132863e0c.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999545; x=1797604345; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
        b=PlMzhfue/PGNpmH2uidRgIxJAGDxVIX2GU6YBVF7XXVg1ECGW2SzKDhJGBs8Ll7hbG
         C3CRvQXZPAnYGsrDQXVRpyz8tU8ogRvVN+D65H4h+fPhoVQif/extWwLqtSxWEW6S/qc
         jM5qA2nycaO+Inss3hVjxNf5lIve5yLiiQVvEFc+1A92E31XRh8oXmRLKBj/S8PGV7KQ
         JJWr/SAaDdihwySCvqmrkSqXYaK/UZ5T8qFTKOVqQ+8u4R/0u3OAYPFdxw19k+Z1rzAM
         iBKqnRuRlAijAC0D5ne2Mys912r2hbXh0+NDmwu1/cGbMQG8KZ3WAP233Iei8ncwkSvm
         /tJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999545; x=1797604345;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
        b=v6wLD+MT1IzS1xn3Ll3BNYRuyTgufR2C9qKUUsC8jM2h2yUJzfPDOMIbj3WjQLx/64
         goJfarpXecDKmYGd/6OekuU6WOrTeAtBzYWA/b7pro/JCgg4WBVSpOS6exIkII5rM+dp
         3MjWo/cz2BsNVXHotAGV9qkCzTJcupI976KbsZVFTIQgkckupQFHS5WHdG4yk1ffoKjD
         9wXfOciBjEdYOGvrTBlcif+J/LVMJRQZtD7jxDmjOaFn4kxuhVUak9WmpS0G+DlchU38
         bSCCnTT3AEIZaMVIJnckHuLBpL+RwhkBOpUipcAGRk8/QpG3FnOerVdeIS0pUptrgM0y
         jXPQ==
X-Gm-Message-State: AB4q+uHDNnCMu+h3sLpBddDdgqa+NY7UQijMgOCnHN+2z2FG17y1ZQmM
	z1uIgFet7Kmhcpso5QmZCdeDdT3Ak1RCZFzPbeiT/xfE4LZQQEklesssp+L1tFG3zLPwO368hVt
	Mry9cf770i6JdB3tQwILgi/OGJ3ccXsE3WUf3pcUwwDET6R06WyzR5cH+x0RsCeIC+/Hq
X-Gm-Gg: AZFdTZfsYe0t1SgYHFZX5NnoScGJxPqe0I/NUTKXWn20m8sCAy9CmmI3KsMQwGNEfLv
	XBxeupouIdMMNiwZ9V/8+eK7mduS6ZwFA+PoXuNUDXI8TVI3WqgV9SmuiF5pMGFBGrcG2tvUaCV
	K4ahmQT56XGfJjJi9jBUNs9hvFEcCeSuxEnfCOsXMPpISWr4GP7FIl0PF+fYHSA3BkojF6XRY6H
	LekdEcPCEyUP/jD2xojXY9ogcUd52H6RHQrx2HFpTtwHAk0v4q8qOL5LtvijJk+dHPC5vB378//
	sLZdRRJIZGZMdBEJ6UEFwqZUx5SLXiwpOrSqln6fvOmT6Po4XxxsrOf+gLw6F34VVbbRWpoAGHC
	cVyU/MS6KoQUx2fwEum1LeT2xTGc10HpmBeiUzhVmZWBHBzgFjKAT/1fB2ZBXvpgT8AJYZTI18+
	IC8d7XssZ+Y4cT
X-Received: by 2002:a05:6122:328a:b0:5f0:38eb:6557 with SMTP id 71dfb90a1353d-5f06764cc98mr2630406e0c.22.1796999545096;
        Fri, 11 Dec 2026 06:32:25 -0800 (PST)
X-Received: by 2002:a05:6122:328a:b0:5f0:38eb:6557 with SMTP id 71dfb90a1353d-5f06764cc98mr2630381e0c.22.1796999544738;
        Fri, 11 Dec 2026 06:32:24 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm6021252f8f.13.2026.12.11.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:32:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:32:22 +0100
Subject: [PATCH] dt-bindings: dma: qcom,gpi: document the GPI DMA on Seca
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
Message-Id: <20261211-seca-gpi-dma-v1-1-6c5c5bdb48eb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHUJHGsC/x3MQQqAIBBA0avIrBtoJCK6SrQwHW0WmShEIN49a
 fkW/1conIULrKpC5keK3LGDBgX2NDEwiusGPeqZNBEWtgZDEnSXwcVNlsge2jNDT1JmL++/2/b
 WPvi4zdpeAAAA
X-Change-ID: 20261211-seca-gpi-dma-8d4c11cb2fee
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=wdsfyU+XeT8YqPCg4Xy/twlSta9DePGnxfTcKVnZpAo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrHAl3eEJ9vnKrIdhWBk5kjXPjua5ntukCdzlIP
 x5hXvSrPXeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxwJdwAKCRAFnS7L/zaE
 w1RPEACMi2TyuT0bEB2N7qmVrRxaN2R+BWKeFJkhi8UpEX14tAA00feEdFt0zcNEVuVZ87Gyj8H
 R76ssJsEePvo9/QBp0Epj1UuIaNSI7O16JM4KJTAK+gmsRxXKs89PW8TwpqiBTYlqufvRn5qRjB
 Lq6iay7uanGHalof5IBXwtSmubN696ni5UO+tRF5eSxapv60UpnLUljooGiLNY7DwEcLnmN4iTQ
 RUWURLrJJ0xB+vm44Qu0qS6J/3GDlSKgSZ9cS1q6X1R2v8gEMgOPpdIKt9ZdrisIgaaFWB/EONv
 mpjUWcZG7sU3Dk7Bi90Zssi9pb7877GGK2beVEhwR4A1ZzSBNC118C8+JnQOSxLtJ9YqWzK8oBw
 9YdhHk4VNS158zx2hzNMTtXzbo2J2Mejc+QY6ZZ68ef0fFy6Ht5sqOUclOWwEygxEsCedv/jBRj
 OYxVbnjHmXPM29r38ZNI8utyzwmvs3cdCrRFIyplQ2bO1tvNUPM+ihYGkcIkRfOd+U9HDKIltF8
 jb7caHgXdBNY6ngx5SipRtEax9jFY+et1Ol2baDFicTaM1arYlwNgMUDgnOF+va2wxNzdOarEt7
 glU8ryWZqQKR5SNbCv0gMOE+funUg9NNgTCQ+xVahFWuzdiSpgrXiKnldgc1sQeQTrx4ndrnRKB
 HCwSAgmhlDyY/7g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX5WUXA8kc+HFA
 PuTLFo39gzVLjtGUiz2UcaPe05cQzbfy5usmoVvsYhxRb3pa06apAtskJa6T9PBAxK2ZREs2N5F
 sWaBLhjqCgF4ZMWd6f0mAyi10OvSZT65sCxNRp5Jt2IJ0PDHMQ1JWuop++foG9VvLd3YrWWsJH8
 CIp6JUtDnNd/XF6kvYtPwfROXB+00jCAPqn5QHiO9iyPXxtoxyxlWgwOvlFLSnnCEDohsxdtzff
 uFfEMTP8f6o2nsTbTj3BEM/AUuAK7UKbXaME4PNutzaXQuiVPwQIooEHYs1fj37AM2kSDVly7a+
 SATwQIN1FWbXKQstsUBXfgm4z0rBmpnio2ocyrjD6Uv4uriPVnRN+ExLXLEg6os89yo1EnmYRoN
 jqKM2iEAzumyOV0SKa0dYW0NtOyJn2tVlH00rxUnNen8I9rH01zqg1De9lUvxzmt1jPZP0DrjRT
 uULvL1gTPZuxbyKgoHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX32pE61FC63c/
 EacyujLkhdCyKWbgDfRyrwxthhaVjJZAPaPBEyObtcCF4RdzX5H0iDAuModpVGpfjAI+iMMCbeu
 Ch4DxqurDWpMuBwlNJ7Pv6XrqgwzA/M=
X-Proofpoint-ORIG-GUID: P87Bl2-8eMunuLOlbJ5gWetAe9wG580-
X-Proofpoint-GUID: P87Bl2-8eMunuLOlbJ5gWetAe9wG580-
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c0979 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=d2zsD2dxBEWYF_Dv-GwA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Document the GPI DMA engine on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c42017538e9ad0bfca224903b53025380..271e4399a7f3ff69a464e5b0a226aca60f239810 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -39,6 +39,7 @@ properties:
               - qcom,sc7280-gpi-dma
               - qcom,sc8280xp-gpi-dma
               - qcom,sdx75-gpi-dma
+              - qcom,seca-gpi-dma
               - qcom,shikra-gpi-dma
               - qcom,sm6115-gpi-dma
               - qcom,sm6375-gpi-dma

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-seca-gpi-dma-8d4c11cb2fee

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

