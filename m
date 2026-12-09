Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834721;
	b=tzo4Lo9AQCFjO4/eCVRrwxJlPQiyrasbOu5UTfMPoDtGYgG3gy+tiJGN2TUVmXk69Rx7
	 NtmA5JuAIlu3X3aCGWLyVyi3DK/VgpY0pHDB3nH7dfPZH0o0hLl1kkNPb+JsphVZrKPFI
	 pZaKMjL1cKSuc3vEt491OabE+gbf3QMb8fXmmCxRYSxf8gEXPf5yberNcVuN6aSyOYsxu
	 itnT2l9pUsuWw+yYJ76ZiHha4drLJ4iKvsn/GhZQPKjs9H86TX8/8QA79YiukN241c4UZ
	 JgiJXlLHN+/36dQ+chgJ6lbRrxhPC+GzkX0brOI5/ELfineivLYwohGXss6UUmKC+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
	b=wcGZh94IC31PDkjKCrRhkxIYiMikSsRRoxvzvX6Ni4eALQuvxHPjtgcjx9KZ2ovjtv2D
	 S+PqcqjbiKmaX2U8148XE3dXKFWfOX5UpBCfZ7GuUFOuHyZHDgObICMb723sqmyztKX7+
	 vU4IyyChqeV+GnWZn1sZ+gJdvqEW2Vwjy5+AxkfvSrqMGHXJoKso2ZgG2NtxQegAGpBLM
	 l1ai7H69IgOpgDuRb9Xy0I3Mdq+FW5uT9H3EJf/Lov8jmEa6swWwc8nsJzf9lXK4hTzBX
	 OATE35+FHIH4PrFubd78XiH8i5TweZEbwTlDWEAi4psp23q+OWzrr9WkSeSWkPuU/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LTGalSHe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZldjKeQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A16606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LTGalSHe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZldjKeQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9G399b2234455
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:45:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MidIfZj2FjhqHEn0m2x8Nu
	xy/m4c52b5aKW8nhrHcUs=; b=LTGalSHekV5i+sYYAR73KzdXhMuaHUPk4kT0xY
	3AIaNd5W9+GbqLAioJQ6yMpjGhbjVdr+PlE/95M3UmwKgjHlTymQdAGH48sVCRA9
	OaF5V13LwSqZcU0H6OXnKbtPCtTcrmPCfTklwwWe5eU6El6+/kqGWsZQkI0HhR8N
	3Xn22kj9QFuY9WzM0Nk0fUjx6TKqVE6wBIeVo/5bINSXjPHu8LcITjW8VdIn/kXH
	0uJajR4EGUWaT+ALpP2e1mONqsgDNV/V159P/2sexz/hrzJrTixNtdwKIYETqgSY
	y/2N5vYK7z1++nDvB5i97T6wGTbQb37nQhdpu+UUqy89ZmHA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtckgbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:45:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d62b80650so23982001cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796834719; x=1797439519; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
        b=WZldjKeQFcb1JBqgMlUCBdhxmp/mDiNYx5Cxe+VM6JcXv+hJ5I4F4S0kwtZvh0Eljt
         cjd8Rdk6UdXm05q8ainVQXVwY7CvmrofsciNLtanq5I3EHJJjthZPTZtIcTAQ3gQQOmr
         Uq+PXMYQZ32CBqAD2A4xIyOg2QVxi+J19BDmmLqhdVubijozKiLm4GhMUGpHcWw+EmCZ
         ekG8mF+J95NOZis0sKOD3sLDfpnAQIy1P8UkVsTyScZmG4kr1/Sxf25UV6EOCzVkv7hu
         a7zU3h5pvmEDNn53DOKMBXEhEIJsB7cVGTxUYelt6KMZKYzrzknfl1hX8Yr7uSMGIgt2
         ZxWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834719; x=1797439519;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MidIfZj2FjhqHEn0m2x8Nuxy/m4c52b5aKW8nhrHcUs=;
        b=G70Bsyfc6+OSYuOGD5GuD25zpEeyHtLce28G8KoO0e1/IEj3lTDlFcOzX92YnHk1qw
         tSSLSOtuiWeaaSQqUkKFexeqTsaVKxZhecsacDhTc2eHXos3p0i1CT/ne2tM8Io2IfTa
         urLWH1qlMl0GnqE1SCeYq7GlByuXtFtxtKLHvtm2oTzdaYAyTMnq4I77h6m6xSuONvnw
         VC9838rrmm3VFwTxdA21lRpfy7xi9sztOYodbXSs08gbMuE38Ux2nHKUgh5UEtzkKMjg
         IHWG25YDNxKz59pR/bh10BNk+7b4xJ7dypog+AUr6LY2NEMoIIy/QCkgqPISDvQRdYbe
         Bm6Q==
X-Gm-Message-State: APuU4Z+04xx/kzr5aAhBZRreXNcv14UoYAij1Z9p0Les583FnbHVXkkA
	q8pNB17/QEzzfO5qHuXhO57aZ/Rgh/5E4n5N9lgUE3cSiArTfwb1wQbzcdiO+ztjjQRKvwzmtSn
	8YMtYS/wT/efqNPipL1BAdv84yOeB2/dS71Gt+Yu0I2XTSOcDa1OujuVxCp/HLxNM3tx7
X-Gm-Gg: AZFdTZe7oE+o06o5yJkOEi81jRtN9u5MAA2/oRhk1kHC424vAUuyoQeAShtk2MLObTB
	Bs9qS+/uzkt3d6/ieEQRrXf5boa36UXDE2XgSBCzoLx9/mWSbsWnIEgmtrRXbqQVnHoQtZ2rF0u
	X8nFFyIr9R9m3XHGsuiY8c3fLyNksgyjNZUzaudorfbqI0MpcBuKoYrfalE5BT1NMkSx5Kvba3k
	MzoV1YM7BkmW+hRXA3Bdo7OnE0D8lk1gMArz/C9U+2a2wpa8I8S3u2KoYvNjhV8VSWbGOQwwEgM
	B/T9zuyv91FyFjRCcc48zMOYypKdt4tsLtM59t9f9EIW2KhXJ/b5NLeDUeybBsAVcM6+Zz3ZU8a
	tLzLKzMMbT/FKcEHpmGkbrRvJ80CoWZGWfVBY8vcwcPNzg/u2BMIgnHqFuPgudohh/Lv5kFA6zA
	WdM8MmOUgtBdIJx5AZAVJz7YmphgMMKwaXNwPB3ZwUjZcetKHBNx/knUDEVPRYpfc=
X-Received: by 2002:a05:622a:4d4e:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e7d957a0amr49248051cf.2.1796834719255;
        Wed, 09 Dec 2026 08:45:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d4e:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e7d957a0amr49246791cf.2.1796834718357;
        Wed, 09 Dec 2026 08:45:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19de282asm404905e9.2.2026.12.09.08.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:45:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 17:45:12 +0100
Subject: [PATCH] dt-bindings: crypto: qcom-qce: document the Seca crypto
 engine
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
Message-Id: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJeFGWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eLU5ETdwuRUXRODtETLRBMLIwNzCyWg8oKi1LTMCrBR0bG1tQD
 5W8v+WgAAAA==
X-Change-ID: 20261209-seca-qce-40fa9a482078
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1042;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pMDC+AQgr31yX6BsoMrAT2oWHhX04qRKXiVDMknsS8o=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGYWcCPo644COZvFhi4mVXB0XBJVUWrWlQUWUv
 6m/vJjGaliJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxmFnAAKCRAFnS7L/zaE
 w5DhD/4lXL2w/EyIc4uxFp6Q9TMHPYUbjGnBRxxo1cXfhwXEKNpGFIgZ2Kmyf85lR3FqlfM7TET
 oqtWe4GCAey87YtJYE+8rM9lqDb2MgM99KzA6WqpLDf9nkQSJHJ8Lf7c+YVtNgOxzXEt67c16IJ
 l53GOOrfy4vyMEzpYHoAv6YG5lSH++daXWwea1XB0lpVdTdprqHQ0xyuvqVz6f+iTViWC/Ce5MG
 znMx+aMVw8NlL3m17/mwU04CeOM4tv2iMLmnLU3lF6U9lRcWtn6dUExJJ+o6G4M7ITHFulwgrCO
 VwE8OMwTrBo6qje06xC5UHLjtart04ivh2oWOKjbBg38KqCDH1zhrU+VfSTGash3S1uIuzbD0N6
 w3kFbhglXkxazs8Nx68TG0PmzPnSMusABo8S8SllVK5HSTZWIG8ljPBU4vIrLdLBqjAdtw2l9df
 YsbO/bwX92yuKh//hUHw/1oLHEG/yMhDxoQq4CVP23ST9mQwsVPeBBgVLUbFLfTh33ou7veEwN4
 2gwoF74/J7hrrQnEr/b9iNtiuOCVEkKMfCwPyHhfkx46syJ6RfdP+nTxhfF5hmmLCQTRN5DzC9C
 bOW2imhgzC+gSHL8Dujype7Qlc97nO+WMCdEYs9fA5POUXuSEGWCoW4MIl4uuUYvj3JErduSjSO
 b3iGX6W4XZDH6Ew==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: avNbQZkqSchR4iXUAWY4BT_iAAHELxew
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfXz0l1NJibzesG
 tVFn4Ie8A+Jr+3BcXdTKxlMVO1SsHVQhye3hKTFHz7WV2TJID5/+LmO8Jlx5XBBxoKFtMzarEdV
 C3dzC1vC2kHi8St4RgN8EvspEK3brpE=
X-Proofpoint-GUID: avNbQZkqSchR4iXUAWY4BT_iAAHELxew
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b19859f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=h5gHgxiVUI2Gz8ihmKQA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX8rFSbyZhG7tr
 bstjm6ZROmRTc+RtpBC9uNV7Lywfgm3CY+rwSPYGCiBY6VoWNwnaHSrtgyMyjvwW5HTppeixfEa
 T+VNl7nWefBQBtb8pgX0UY54aKSEpG4gxvHgiTX48NppslEjfqhBx9W4qrMgb2IlOhk9jsh0ku3
 cDbx73kfwH9Q8fxfhErPZ55ZYtfOyFSYQY1yZ3BRw9rV4lDKQ5CByom9BrkmphToydsSfuhDM1P
 L/5B7yeCpnYfE3EEai512yC6RO5d+ppvHPynbydwpgNo2JD+w5Z0QLS88MT+c8jmZxJ9Wb5YZAO
 n+B5DIpap6ZIPv/zOvuGAEmVahYxp9px02TAzQ5lGVnLsd2OfxdVti2zrbMxS7ePwPd3hVH5xWq
 6amaNYzPghFTqmPlsUZMa6mIhpUjQDbpIt2h/2JBsKCpuOeN/ytPXQjn1x2jO7JStwMFoCu4XJ6
 sAAidHq2TYZYaNSsUoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090062

Document the crypto engine on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
index 5a653757ee752b004d1c9778e512b74ece469f36..f0aa9612895a02c98da5bcac1faa97ca5aa389e7 100644
--- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
@@ -54,6 +54,7 @@ properties:
               - qcom,qcs8300-qce
               - qcom,sa8775p-qce
               - qcom,sc7280-qce
+              - qcom,seca-qce
               - qcom,shikra-qce
               - qcom,sm6350-qce
               - qcom,sm8250-qce

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-seca-qce-40fa9a482078

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

