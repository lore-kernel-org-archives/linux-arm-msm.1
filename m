Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636056;
	b=ARmn9BILz20Oe3GR3jhPpdqeTS2iLl+LxxK1ovwBQBLb2r9i/+XTLfBGHbCFE61h+XrJ
	 MawS2ectNq20sv5CyPRNMPW5xYRCVVkrWW1+ZyFgcIYTk8g4G1v5rZcL8Q9MX3qC3kpVC
	 5OjpgOaGLBGrl6SvUsUPi8T0ECJKc8Dkys9rJEbYDkVmh1Uwu2qiXojdG/JWStzE9FQdU
	 WpuOLSUzFHC4ZSLO1zvDb5xAw2WvFoWkwg70xJYo1aSoTuhg2MdrL20GxEsLc1atV1EG7
	 bFEc5qLPjD2GNVZpXAf0V/fr7gNm6Nxg30SIZEpZMx2fH+kDf7zTchj+0G4YPuJtG8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
	b=rMnkHC3w9zuHYJIQykvAW5bvoQLuWAS0havSWCdShMX+g2wIawK0HxG2Pxl8gvSHQl7m
	 pNjjDYv9uWwM3kKP1aEcfSDp4XGsTc1n5+X+V+X+G3RHH+cCjHuCLiIpnODAe5ovEX1rd
	 06hHUhu86RMrvVlx3WADiSIdBzA3StiLQUxypGw4YVd3UFGuKbHLDOZudG0EDuY3QMTpm
	 cctqz9rNN11QrBblxMmzESR3zssdPZHfjWib4CE2ZTDQD0Ya0W3+Ydqhei9aGAZtjxRB1
	 V2Y4Lapysx5BQn+TWNJDnboUkwe3MnUpoZVXQXF6tKHxu4UdYW80xZMSML/9Ob6+qFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QweSkLmP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sick1GaW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795B7606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795B7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QweSkLmP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sick1GaW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvZr1026190
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dZTEXQ3wQisdPlHxngerIs
	TABBqdEM3kPoyIbIrjR3s=; b=QweSkLmPVWuCzsQFSurMiWjpccS+u0s+Qwbl4n
	aZgSrDqUjk/Gfx7BCMh/QeO9qt9J6T9TAnN3yLgQL7Z73fkAa5HPuVA8PmcbApaL
	EW6aaJes5rjH6yKFb4M9pz8JQxnN3YUXyp5gS2PlNjNqoz2PzKqLaHpSxHUWV+A0
	4PnVsyR/OPEqIA/l2Or1L1KWDtQ0Nwg6QvvIk2RvM+9r3Q/fC6PNlniWtpkUMaMG
	R3j5Y/zd65a47ZWqz/7DSOmNaPkxlCpKPbpVr2tP2yDL98JgyFqdBLgPgoGAZu7s
	byU7osYKwrPedLwPD5YV3HtcwQl14h6Ukw/bjqFmFUs8P6MQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshppxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:34:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495af07676so451633585a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636055; x=1797240855; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
        b=Sick1GaWpv83Cmo4O4WEcdLt/ZD3v+oODvP4KdtroMFG5NvFyGvmNf427C5BjRS8YL
         l9XK3LTKstOrnhMUzDZwG7rIA6jdfTwsCKzTLADeM+MhfUTRu2YJaFfZpChZWRRqhjsg
         L8mJagb/lroZZElwFghXyHMK/whGxISueHPMvj/TjNBvWIBn6C/8v9LlC54mEh+WmPz4
         KzirUb6rKyGq1ix52jvGQ4Q+zz+9cy3isUdvtqDgkBjUup+km1aD7OzSPKavlSv8x/pc
         079s3hMFaOmabOOVtofTLLROQJ8R2kXue5wrQIWYg4cqt06rd/zbE1WKqZawSTn0SJZt
         RfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636055; x=1797240855;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
        b=hBzo7uXj8e1V6Qy6a3HNgDVGe9a8eF4gloHJppg1v8Ie9YDwHCBbYOJgytZaPd8IMU
         r1ZefVLV/ImgfiJxDIPWDMWJ+NqRrVGzDshCfZiDF9U8zJEbnHiTk1i/GgCQTaf+fZ25
         4hhXN6cinLwTZlZtstgOcv5HXthOueLbh04kWzaOmIqJOEXQJwWzCG90EpALnMtpWwQv
         Q+0zpIOzrlHgZC9bx7lI1cFiZyd0vDijXlDqWZE/rD7HLxupefAHpjX4VjtGba2+s1pa
         9AO9oUn6nY3ZD3DpkZ8YSHzpWeB99TlDNRB161bdNiWSUYfq4YcVTDtq0QnXU/70+t+i
         UcNw==
X-Forwarded-Encrypted: i=1; AL+hErE/7VWNKgQZ4oFguKJAMrpj6ec1jwIuIFea8h9rqxjANOCgGeAO0+Sa/axBLGZ6U4aQM6g3hkygo2LSRNn2@vger.kernel.org
X-Gm-Message-State: APuU4Z93JdG7QFj5bO/KZvyVyWJIgbmKEWS1BplhhhXR0/U3Q3LV4VYv
	rXJyfTPn9JA3mO6EPUaeg9vaU2T3y+PLbWcGJTwqnEV4n0YSCpfPhUD4VL5gL1uGaink4x0uTrz
	vI3ZYwdN7raLrolRqwaDKoQVUEqfgAKWHe+eB/xVxgJ3dAZ+QIqQzwpejJQyihZhHU6ur
X-Gm-Gg: AZFdTZeH+tVzw22LWHfYMN3E9VXH89P2ad7zSG7u1cNu2f/d8CkeS7b6XQjAeyFE+SD
	Sk6cWpqTDrnJopxPLBYUfY6IEvVJgIgzzbAPbEXUhIi1C2p15zioRil8HJpoRy0YTYWjjo0GAzh
	/OCvcYOgyFfuhN/17xqpVO/S2X1WCLMf9PjIHahmcR0eXnE/RCLO6/9vf0JI7mynhNd5O2WgOaA
	7lPJv3XtIRErGa3uNuaKzA0hV9bIObjh33CdIOhJwQ2UdP8ePA8wu2dOV1ak43RKa12FsSVf8iP
	KXUIec+Qg3e9mPHwsKbJMptnmMO/tS5foo75ppJ0cRRUEo8Mgem9eEey4lzYSW/uHDYKqEJYdij
	YWwS4XzLTAq7QIUiD7Es+HeCq8gPdw5F9mPUhI5Tm1KN0K1k/6wgjWo6Oij9jmoaa7MK7d2EmXl
	Uewp84D7qcwBkj6zfOHag3QiFBJbt6CxFEkXQjkEGC4BjlMs6zyA2sOLasJvvZ3uQ=
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1391657185a.46.1796636054486;
        Mon, 07 Dec 2026 01:34:14 -0800 (PST)
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1391653185a.46.1796636054016;
        Mon, 07 Dec 2026 01:34:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm114325975e9.2.2026.12.07.01.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:34:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v15 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Mon, 07 Dec 2026 10:34:04 +0100
Message-Id: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIx9FmsC/3XUy07sMAwG4FdBXRMUu3EuZ8V7IBZp4kAlYM40Q
 wVC8+643KaLZFMpVfvVf+z0Y6i8zFyHf1cfw8LrXOfDiyyArq+G9BhfHljNWW4MqNFqC1odE6s
 yv6nKT0WduJ6qMgFLycglEA3y4v+F5Ykv9e5e1o9zPR2W96+PrLjd/eWoxa2otMopABSIMRu8P
 dR6c3yNT+nw/Hwjl2FT13EvuaY0isQp4WQy51RyRzI7CbEpGZFM8RI0OrDJdiS6SE7bpkQieVu
 MhVLAY+hIdid10tmtJiLnqDAVmzqSu0ih3cDViZTylNGBjwVMR/I7CaEpeZFAOxqdtyG6Xu/CX
 mrveBBpkgFwBtmFWDoS6D8KNIxNSlJrRdI3jKOPRL18ABcLoF0WwFaXt9ESs5OoPQt3Fra3HbZ
 JnyhiNGZKFLlnjXurPQwSHZTXk9XgAgYNPesy7FJWu4mwTbsbcSyapAOkG9b5+6AvfHyVv8bp5
 7Sfz5/8FKMRUwQAAA==
X-Change-ID: 20260610-qce-fix-self-tests-492ffd2ef955
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5506;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=0cnOiU0C27g55CiIuIedAjRTGTmwJNS6xSkWfBixnl0=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrFn2S9A1BMtmWk3VStKxvcgJw75FwS29lkAL1K
 c1A8JIOZw6JAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxZ9kgAKCRAFnS7L/zaE
 w96vD/Ykt9B9hF/hGb5LQczl8Ml8sKWr6F5B+t2wiX4AJ5iykr/oQxhRJa/K7ljea4FhfgIk1Em
 KpueVqWgX2KUzfduB19lZjyDXSk4ICpHkDNm9hGGQdfOfqZ/krvFl3PaI32ABreYwQA9mz9XIH+
 4N2Jt6NRfM3zVn4S2AgS8w0lYccEYltlWUR9EnTQrLq0f8qBZscIztlVNSB3131z3fIDueuxwbz
 1KETNK7DsqOG4tiy44ScOsr6S972H/R+/ARAyunQJ7e/YNoEer4VEXfZX2WhmqmuN10sIB6hCna
 bGtzXjcyKJLNm6Xa4DXvZfrMn14pL5png+0MXDFvFD/+sSfPIeukVo4xxLIUzlx3TFoGqfKTbko
 ZC1u8k7MFGh3T/ivtWJVD5lk/vOQlzR0Hrqb55B7cDi+XJ8/Ldn1aDz/1Bil8mlKOPkHCjiPG81
 yFX+6JwpQ97mO/gDlsSnx0IR6s/T71W0K4wGjl1OWJ0W4Uru/Ai2cfpzRm2JGaTrB8pwzepdoFe
 boQW/9hmjDxSi2A6hNbzDDxLdNKlpW0odvQYBjgTaLXrjnrD0lZLM3nmOy7fyfNTECtiN+pujsD
 AhYy6KdvIkROY19CV7vWGbh8mNlxK/i750KrXSEotu9yymKsijM9oyGXhIieRk+P3LsE49GPW4t
 01d43oxZtySOw
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX5bJ/6wRnOfjq
 nrKqAHzSrg9KXiR+ru4iG2Alr5pCtamlLbkxitW93J4fedjH66YmveAdVuKUIUcSM2yYFYKmEAR
 lmtvjR4W/rj1EkvQUYkez1/VCjKa67s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX6ZqhWSG79sIe
 gT7dxKfhowWzE4ZNvypiFbtB4SICyj5vyoyOgSkNaJzClCiruMszrGfY2zw+eSjRjNZ+yM1L3SA
 uJKDxKlEMZpR//bIBDYw6oi+CJprMGp4LW7OWEXPEH1TPLM2QSW5VtLxaAKGWy4Ua8GgUyqQnMa
 KnuM47EuE56M2SQtu8AxE9GsW1iIKRvzhN3hMH+JiL1a4ykC8xirGQO7jkiMxO4reQsi4admLxt
 WkfyA40mUfYRkrWXNeBh5W5mRyiwe5l7LA6frXXkEcNHqZoJGzwGK49fUOCTpl+QJ6GtUgDceDs
 sqsj7zBaeyjIeMJ5mftiPizRgdGhorjVWfdoVWoYFEVvZoUdhEq2SewYN8+9Binqu2Q51XEJ5MZ
 gFTx75QaBqh5nODH9Hg1C1QPDwqTBQtblt1E0M2WuxUPcT1k3dKnPevsU+kMgvRKOwtsem/LTa0
 pTNCURECPCvQKf8ZBHg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167d97 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=wzu_yjjtnJo_jeqIb-EA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: vpUd1C2J0LzC1teIpKcePe50l31wxc4W
X-Proofpoint-GUID: vpUd1C2J0LzC1teIpKcePe50l31wxc4W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

This is a revision that squashes the previpus 4 separate patches into
one in order to retain bisectability.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v15:
- Make the crypto auxiliary driver depend on the core QCE driver in
  Kconfig (sashiko)
- Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com

Changes in v14:
- Remove unneeded MODULE_ALIAS()
- Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
- Split the runtime PM autosuspend fix into a separate commit
- Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com

Changes in v13:
- In order to keep the history bisectable, squash all 4 patches into 1
  and update the commit message
- Drop Konrad's R-b as it only applied to one patch
- Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com

Changes in v12:
- Correctly check the return value of __devm_auxiliary_device_create()
  for NULL and not IS_ERR()
- Fix a comment referring to removed ICC code
- Assign the auxiliary driver name to the auxiliary driver structure,
  not its embedded platform driver
- Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com

Changes in v11:
- Rebase on top of fixes queued upstream
- Drop Tested-by tags from defconfig patches
- Tweak commit messages for defconfig patches
- Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com

Changes in v10:
- don't pass a NULL buffer to sg_init_one()
- fix byte order of the imported hash state on empty finalization
- don't recompute the CTR counter in software for every request
- reject skcipher requests with a too short scatterlist
- check fragmentation for empty CCM decryption requests too
- don't use a static loop iterator (duh...)
- initialize the return value in qce_handle_queue()
- Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com

Changes in v9:
- Rebase on top of cryptodev/master
- Rephrase Kconfig help text changes
- Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com

Changes in v8:
- Add a patch making the crypto driver *not* register algos by default
  but only if the user explicitly requests it with the provided module
  parameter
- Use the "offloader" name for the crypto IP instead of "accelerator"
- Fix device module table issues
- Make the core driver use a list (despite it only having a single
  member now) of child auxiliary devices to register to make it clear we
  have the intention of extending this once we start the work on secure
  media playback
- Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com

Changes in v7:
- Add follow-up changes converting the QCE crypto driver to auxiliary
  bus, adding the core QCE driver under drivers/soc/ registering the
  auxiliary device and removing the BROKEN Kconfig label
- Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com

Changes in v6:
- Handle all zero-length HMAC finalizations (like imported state with
  data already hashed), not only the genuinely empty message case
- Add an additional patch addressing the fragmented skcipher payload
  issue
- Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com

Changes in v5:
- Dropped patch 1/8 that's already queued
- Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
- Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com

Changes in v4:
- Remove remaining ECB and DES3 bits
- Pick up tags
- Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com

Changes in v3:
- Remove even more algorithms and dead code in patch 1/8
- Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com

Changes in v2:
- Add fixes for the full suite of crypto self-tests
- Add Fixes and Cc tags
- Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   4 +-
 drivers/crypto/qce/aead.c           |  12 ++---
 drivers/crypto/qce/core.c           | 100 ++++++++++++++++--------------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++---
 drivers/crypto/qce/skcipher.c       |  12 ++---
 drivers/soc/qcom/Kconfig            |  12 +++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         |  91 ++++++++++++++++++++++++++++++++
 11 files changed, 176 insertions(+), 77 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

