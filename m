Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307756;
	b=zcG90FZHGSC+IQGanvxocjr7v7MlGpl1OgS4iySphMffViES9p2M8X0yZ3L8bYjbm9r6
	 YdwEZ7CE0zzKixLiE9X0KiCz8IBI/WlQtrLaoPbGvHHSZ5r+fmNHemDOobgPQU1ynCoD0
	 +Yhc3uVr3p8BAvmgOgrL1AEjbEF74mg6+ggqJvq/xYWsDPbmTr0+H9E4vykUKo6IQRTD7
	 Gi92QuFb9WRXwAGZNJKm+/eDvNQRMNM4fZA4OuerdbnKP1jPR+83AN2kRGeU1phr1onnN
	 r/9kLJOvZGantzPpOhWdcR6wGckiwAGRV97x/E8NLcGLaDyhhUxjpqPHzpzhF8qOWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr+5u7nEVE=;
	b=b3gjry3lJuIYklrKDCHCpEL4XVZIxhxAOwwiaBcz3yh57xBjWUFKRcd9YqkanSuzJZzC
	 yrrF0IRReS8IxCKcF4CeSlLL4TxUfBgR9SN82p8ztkJ15onaK7gL/wDikdgVR4+p63R1S
	 uR8NPD3saE07Gx6jQaAFaljsdtuMAJ8DaVEhULomIXaqWjzip2iPifCIUoNM1YX9FoXuY
	 RpdMSgEMDF2PhbRQxJa8XC2sVeD8299NV9Aa6cO3HcObBkqty7cT2iGRvZGKJ4J3bDu9u
	 1/Pytz90fnT1+cMeMkqQyGeE/Ho7Zy52/RHKNm4eR2tnRmbbFb5EcJ+l9V07//0g23A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=APe6Zyh6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NK4sMy0o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8A6606A337
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8A6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=APe6Zyh6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NK4sMy0o
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EBNBE3610287
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr
	+5u7nEVE=; b=APe6Zyh6JftPVwkEQ72/q2rzQFaoBz40kmlH4eoMldQPN1SP9E0
	r9vypETy72f6nzZnm4QKlLzHZVBXPSpqcPsgIH2u1R/FSGvLTKlZj40/8BiDbu1Z
	lfZz0bZPtmvpIjcn1m6RgAJ8H5GcfgbkLZVnZqQ9tpftsU0cUfj5rU74XW1Ea12R
	1IKqVB8lVJmnvzVhXOiqdTU+Dx8/+ZJLfasFHj7lXMYUandrO3VB1a6HVoDagE85
	z+3ojYn1+6rbqPMJiOh2Ijm5A0x7CeOWnkwOzw2EKXNbELVTTARPS2f2Wc8fJtYs
	81thLQLnXNelD6h4LapyqMnf9T0uoU2yU5Q==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41vmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:22:34 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6798fd97f3aso24731701d50.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796307754; x=1796912554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr+5u7nEVE=;
        b=NK4sMy0o+5TwlYcf/FVR7JwtDBqt91IVK26PkNqYZCxIEbDrNYSf6RrqqbwPMNbNkb
         Oi90uKxHP4i/tHW30ZAmnUBjc5/gHNTS5Ihf8cTBoMHmpk4PP9rBLKfdNJv43rtGrdAt
         /MRDvzmr6lOZXT4Fg65ZqBTqZ2AYxGQU2OSrQkQJQYo8BIaaGII8IS94zN5Kv9Cefu89
         O3pdpM2+H0zZ/zkwz4hElV1FArPzVr66I2jLAFB9leUv16qimiRovFBgddRqFzh12y7M
         vHFUgsTV71UwI08iVIN20Zs8NkcAIOl2HXImiN2cV5/YPNOeR7+81Cxgq4OIUsqcQFTJ
         g7Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307754; x=1796912554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr+5u7nEVE=;
        b=zP4REIpL+gOHMRKsu0X5Xs4nfUGPpdeUA+ile7aGeplrNr1z+CwVVFqWgRdN/I/T2N
         QkX+mstZOMIdxRa67u0uOzpOerZYghE8DAGn0oKpMMKMUrdkrfF/jm1p95432SvPMuA/
         czAQPrsqBZ6KfRL8a2m6SZPVkIalsTDKNT/E+7mNph9oe6Gu3Xg5UJ7W3/pnEwCmZFKN
         A3SyJR8WMgI8fe/Y6j5RCXB+FKK9Wp8kQOqJGOp3ACRQM/DiMh8XjTiHMggfTQeXhJ5N
         Io3gyDaRi15T5JPmdmnSryEqrMYQ1PkZQAVN8KbhSmB+NShB5OwI7Lqvv8gQDILoC+jS
         eTww==
X-Gm-Message-State: APuU4Z9ODS+hRp/oqaUDMFIlMq1FfrLV2MqIfA2g6iY3u1gb5Wv6myh9
	NeoiCSGzaqHvlV/vS5qupquK6GWEuVZQf7yNNHVD+d91AChuyAV0t4FM4JNI2b7+liOdzQliz5q
	AcMlALlNEnvOyTwgsz9zs8beDQ6BBKe4rjYkHGiwNJ6yYxqiXl1xW1GFpM/T5XFKQ2YcB
X-Gm-Gg: AZFdTZcyspAQBbjEnLqhgxy7Bw0yaFsFjMo/dgXddnaDrsrC+/9V6pgL1lj15vdfXzp
	sCdkuf6PyeWz7ctc0Sohk7PPq04gG2bhoiGWVS/KJPunHEjo0c9Xt5LfAUvuz8j9YAHfMD8Xnq7
	lDzp3Kpc2bWrYrU+c1tE84/ZxnLHtOiD56UnJRmCjzaxdrXOvTOz9pWVXrm92O/FxHvnc/qzPG3
	/OVYm5ix0YwnD1tCyzB3JHEHLVNZ3tDsewODZlyHUQiUiF9mqyGtlYYfuqzKTHm3tMID3eGjtDB
	ZOP6jjhNdzcaDcIsda9jjme8intoRdZH4LwZETRiWFZl95/WLnQYspgMO+shkLWXkety4fHAnho
	u7ipsGNkubxG32MMm0BVqJp/GJJN3X2M4fWquhNLfJBZ+7v+xfimOYh7drXBUey8qB1TdW8dvgC
	pULMNK4PYMn70Y/q2lYLLlgegFpP1H+f4VY4CRzhBRstHPlFiwxxl57W46ZNSyiA==
X-Received: by 2002:a05:690e:4396:b0:67d:bd3b:2877 with SMTP id 956f58d0204a3-67df4425b0cmr10641034d50.23.1796307753529;
        Thu, 03 Dec 2026 06:22:33 -0800 (PST)
X-Received: by 2002:a05:690e:4396:b0:67d:bd3b:2877 with SMTP id 956f58d0204a3-67df4425b0cmr10641024d50.23.1796307752840;
        Thu, 03 Dec 2026 06:22:32 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm83246738f8f.4.2026.12.03.06.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:22:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Qualcomm pin control fixes for v7.4-rc6
Date: Thu,  3 Dec 2026 15:22:28 +0100
Message-ID: <20261203142228.35144-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b117b2a cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=U_Tii1GcUp583C5xjOYA:9
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX3gHmL3Rt0t3J
 6dPf89wekqEZzYJXzctGCZtL+Ub1iJaZcTrUwW3p6ea2WZN+E1OHzH08s/YnxQqlCX7hICgFr5V
 WESlur9gqejE0l7r9wh10MEGWFOnodlbQxQb/I4OtSf1QIDJoG7x2Wj7g49sjlZ0Psi+yPKCpdo
 SrVcCp5yRyJq8w0loWGu29+2E9xfteAbzhuPsC2TGWnqYk4j6wq5vtPejg/66Nl2LoaouaVMVcl
 zI933D7L/BbZuYsyi3g7+KpDQvggSGrOSPBsiajzGUanZwWwaqJzkrVAYBIYt1tIQRZr/2QaNPc
 /xUA94E8hu1Ly8Tc7fD2qPJF4OWTbrmwZZNczQd6zqdLkVUkWUGYZtLnYOyIXuo7KQ0+X9csX5s
 UsNnaiErjeJBCDmUIyG7sWa2+f/zf5hYk0i3h/6lIQWAdZrXkDd6S3GDJex3z3u+rKSf6LaB0a8
 x0m5u5345iOIQxX6AYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX+sIUYPtBqxxz
 C52ejfnU52WAOh/RzuX6FvGRvugfgJoAY3s/au7bLm7fImghC/oJ/jKqmxCAcJSejaPXrJGj6C7
 PrbFtRS+f0ptyJsuRszkmvjHObs/7E4=
X-Proofpoint-GUID: _rNZJbSIAvCgf9Ko6FrhiM_9ly1lTgUc
X-Proofpoint-ORIG-GUID: _rNZJbSIAvCgf9Ko6FrhiM_9ly1lTgUc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

Linus,

Please pull the following set of Qualcomm pin control fixes for the next
RC.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qcom-fixes-for-v7.4-rc6

for you to fetch changes up to 83ce5ad7e1115b39f71fdd961da6b1b05bf2592b:

  dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count (2026-12-02 09:34:00 +0100)

----------------------------------------------------------------
Qualcomm pin control fixes for v7.4-rc6

- mark egpio functions as GPIO pin functions in several drivers
- fix the pins property regex patterns and off-by-one issues in several
  DT bindings for Qualcomm pin controllers
- don't cache new config in memory until it's been successfully written
  to hardware in pinctrl-spmi-gpio
- add the I2C strong pull-up bit to pinctrl-kaanapali
- fix a UAF bug in system shutdown path in pinctrl-msm
- add missing dual edge GPIO IRQ errata flag to pinctrl-sc8180x
- fix incorrect pull-up reporting for non-I2C pins in pinctrl-msm

----------------------------------------------------------------
Bartosz Golaszewski (18):
      Merge tag 'v7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into pinctrl-qcom/for-current
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: fix incorrect pull-up reporting
      pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied
      pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
      pinctrl: qcom: sm6115: mark egpio as a GPIO pin function
      pinctrl: qcom: milos: mark egpio as a GPIO pin function
      pinctrl: qcom: eliza: mark egpio as a GPIO pin function
      pinctrl: qcom: hawi: mark egpio as a GPIO pin function
      pinctrl: qcom: kaanapali: mark egpio as a GPIO pin function
      pinctrl: qcom: maili: mark egpio as a GPIO pin function
      dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Joonhoe Kim (1):
      pinctrl: qcom: kaanapali: add the I2C strong pull-up bit

 .../bindings/pinctrl/qcom,ipq6018-pinctrl.yaml          |  2 +-
 .../bindings/pinctrl/qcom,ipq8074-pinctrl.yaml          |  2 +-
 .../devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml  |  2 +-
 .../devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml    |  2 +-
 .../devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml  |  8 ++++----
 .../devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml   |  2 +-
 .../bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml |  2 +-
 drivers/pinctrl/qcom/pinctrl-eliza.c                    |  2 +-
 drivers/pinctrl/qcom/pinctrl-hawi.c                     |  2 +-
 drivers/pinctrl/qcom/pinctrl-kaanapali.c                |  3 ++-
 drivers/pinctrl/qcom/pinctrl-maili.c                    |  2 +-
 drivers/pinctrl/qcom/pinctrl-milos.c                    |  2 +-
 drivers/pinctrl/qcom/pinctrl-msm.c                      | 17 +++++++++++++++--
 drivers/pinctrl/qcom/pinctrl-sc8180x.c                  |  1 +
 drivers/pinctrl/qcom/pinctrl-sm6115.c                   |  2 +-
 drivers/pinctrl/qcom/pinctrl-sm8250.c                   |  2 +-
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c                | 11 ++++++++---
 17 files changed, 42 insertions(+), 22 deletions(-)
