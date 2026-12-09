Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843200;
	b=U0jcpzr3mlQdCxbJQlpK1Rcbel1Ic6SNYQU+xGBhOdHOh+tnpWCJGBQfeBQSpyzhK3J/
	 G+92aVMuqxgp3q2hCQ5yEPPnKgNh8qNDiemZf8xCyGQzdZYmS9RG24JLUcSXWRNRtZQQ1
	 5q9ADX8/UTTAqjcXaLX0G9pH5DVGX8YHxAWod3C+bjtF+zmLwDjRYnSJwXhxd9r+/hykY
	 mXwXIZFMEPJKD3N8jmw7LSC6QSLVU2QFWTIGHO/iqYV+1FMhh5JOQaubP/RxJsnk6uqit
	 DmAhhTz02AHK+iOghGKc2SdMoSvGRELX7cor6FU4Qp94uICZHo22QNcmGEZJEMnltew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
	b=1rqVlXlCtioQklX4M2rmcLAyb4R0YRyBSd2DiktyHcvRE7qbZu3VI/+mIAQlfjUxIOZf
	 Almo1girbDSqX+jG9M+hHBg0Y0W/SirTcnt8zBNrQhN/DADy50wgoEXWJc6dKAigOxgC3
	 ev4Qr755hRZDnXdjsqaB2rA6PFO4oj4eImLB/5eiK2uZ5JNIUlqa/CnRFsrFYuQ+Qs2Js
	 kRz5Zxyn3M9A88IPJxw8UD6lyAojkQfXjQG6QmzwbNfLYDfXlhrb4W6Z26WkwUTik71Fa
	 9mUOCktisuQBxeUNC5t9k1SfFZRfLvMzGmSHwR1ODXcazGuu4b4+o7ft2S4av79VG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTFKyPO9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIqwqs0i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EB9606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7EB9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTFKyPO9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIqwqs0i
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee0jG1658572
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 19:06:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD
	5o/fobNY=; b=XTFKyPO9Q7a9zGwVmMLpePCzKabq5z1IVRvoPeN4sQOxKIddG/b
	aJtPuribKp7QFrL0OmIGOLPL/RLq8jUyYMLewbVEHnSCmZRUxrC5oQw1L9GaU6ig
	t1NyGwtdP3WgNB6jLU+93ERT71RNA5TvsGN7m7lIzrHei/DaAs00wTGh7KqFFZwS
	jZKh5hxSbMRtn3bEzw+7hi/BLooR2rsCHV0q6+N3dWZOvFLNXwCJORYWbphnznNI
	3CWc/xGfxofX1aR2kBFDRnkwXLIOCi7tPAJ9EHJNe/JrTINQ/cySq4+znJ4wWgqk
	PfpZUujiJMKpHgfeS1kUt17EQMtn8WGO/1w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9ee2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:06:38 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso687315a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843197; x=1797447997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
        b=NIqwqs0iO5QGoAezqP3oSK6y1JAlgK5S1geALzoB3+97u1LvGpBbI4yHZmlJqI1LSE
         smSc/oJaduKoGn9///x373zTgV6lHL6hwykEHxgqQtVRLEtuYEL/487wD50alB3J54AU
         6ESSaTUeiuQuad/WZW/KPFVqLqV3WObzf2T/VOwkA02pqMhr7p4Ccz1zbiurPLFicV0O
         c5IqmpA1oLdCOGEclUfCD0kWpprE45ThbymPUVL+cWEutXlSAlMAD3C4Ntd63zjd4dDm
         6NkrZIl7Mv5duzP6P77BtfiQdd5khmlwKLeYne1pEH/jTSG0MvDUcCNM108FZryUUUwM
         mZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843197; x=1797447997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
        b=ofk1ks5tjc5qNzVbjj6knfFABlC/7esqtUofEhVYbKH648wHZ5Fu6jsdTdQhfQ0HrO
         88EsxAbkyrSxoK8SF9nAnCcVVKR1wZ+XJeMKZnNnEoit0K7LCW5hLCBorM337TOe6hQH
         1/lLoAkEbSFiMwBYoCMisNnWBF5YvdRwi8WpuV6zJZFnV41i1aRI+0BMqJlQMmLL2fGV
         PQ28yjqCQAWHgxphXj7CvT70JBS4oUdGlzwNfUgSkC6060LH6yYAM0bEE/r0ImDyWpB1
         MNIdYHRrIZUkuycf7gsFf/xY6phksQ2dH0H968RSOgsK4s6q5y+SxfTSEJA6347h3eA2
         zF+Q==
X-Gm-Message-State: APuU4Z+ZuRx437u7IgI9c6tV+2G/rtTpL2AbfnGeXh6pfQ2GHPKLuvIs
	pMGV8r8i7PYuhYU5zQnXzu6jSW204rUAeFeu8UV2ix3VtvfpJ6QowQ4RydoypTCd0LRaJeWX+Bi
	j1To/wlcUPuGcjv8h12kRWGya+AqHuz9UkvybCtFl9tCLFQyXoH23gXF06yoARHa8q7zu
X-Gm-Gg: AZFdTZfx9RRATOclXLc9pL4ZR1Oc7EpZKt5ZJQAyDHI4SMdWUEOwoC0S3UyG4daSEoU
	d6Z1kxwfhHn6VbRvIS9ws/54O9rW7+VeJpxxycWWeBW1zDZRfCuDfXoWbLHOJs5zsEKCP2cpfS3
	IQ9ZLp58DZ7ArhjoYXtjEs6MFrR5IBqVDkELrISf/lU+a6Hq61/GPLrM2AJTIkE6wN0cgCnXBTV
	WpvlYvPQF3/Muy/5HH+LWPfTA9yPaZ2YCJZjljq9Lyh0rYBl98jSWIjLDJH7NOpaQNZhRCl8qjE
	ay843xldR2Dmm+cSmxtS6zRlfhNJoH00WRj9DpLVCGwwtZJgu5iDP6Qs3IzD+Q8rhwG3JmEAWlU
	HJnjq2L80TpW2S0wqJDUr7wG2pqJbIiKfWKAHxUBY7Bk/zy1w44BZVv0ro5qlfvklRfeBYT/QmJ
	lvui1ID8SQHPd6D61wWClcilSmuLLFKC5/3jbKn1uKHR4LRio8/6dDiZ8=
X-Received: by 2002:a05:6a21:f115:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-41c5bfcbe30mr2983849637.53.1796843197485;
        Wed, 09 Dec 2026 11:06:37 -0800 (PST)
X-Received: by 2002:a05:6a21:f115:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-41c5bfcbe30mr2983824637.53.1796843196862;
        Wed, 09 Dec 2026 11:06:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2016017a12.13.2026.12.09.11.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:06:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Seca SA8787P
Date: Thu, 10 Dec 2026 00:36:32 +0530
Message-ID: <4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX9gPMwCAxhrv6
 O7W2xxkATckaTA76lQDaN7+J4nAVYMosmawdfTB/R/C7Z9BK23WRW9RZ7DAHA8YMviF6qlK8j9R
 YTH5n2uf518lqKP6kGOVu7RFH0jHcvY=
X-Proofpoint-ORIG-GUID: QO1SX6EbHKxHffTki7ic7WB6byjJnKio
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19a6be cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: QO1SX6EbHKxHffTki7ic7WB6byjJnKio
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX6sfiS+FWLukV
 W6k+CUtgC0OHLPMiFJAwugboFp1i6xfDood9QJs6/393+49ixzBEfnocmAr+PsThz2LtIPRMMOH
 ZNDHpktb3HyGuyoQ6pZi2XsiTJ2DYF3s6b1hzpkKt/uujEWyrZ2buZX2V8Go3bOVfo6q/weneDq
 cGOSwRGNAN6DrC8g1W72aasQCutObuFWPox9Xc4fUfin1qAwjrnGd4ueEqeRGmSkJBObinp29nI
 PPiAknCRlc2LyZVmXJq3Xe4GWEUELC5RSlwxaRb4TP3CczuW75ZMdYKsnCO3wbn0x9Xtch78yhz
 X8aK4b9KgnvmnEOWBjoBIJjDeXKDMwvmICQkg0w5SCF6fR+70zrUMAx0J4A8nKw1WOGs/B2Jw5S
 i+1qfRGtL3fU1j155Q9uzzeSdJN/RiRK4lBjRes1YkF6juID3WY/sqk0+C7WiKSM8Bm3hEwlmyx
 nq+417ybZoB9oLZIt5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090072

Document the QUP GENI I2C controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Use the qcom,sa8255p-geni-i2c subject prefix
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/ad89d2a93fff098d7e87be7c8d978adf02538b86.1796216499.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 04caf622b3ba..4b2acddc23b1 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-i2c
       - items:
-          - const: qcom,sa8797p-geni-i2c
+          - enum:
+              - qcom,sa8787p-geni-i2c
+              - qcom,sa8797p-geni-i2c
           - const: qcom,sa8255p-geni-i2c
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

