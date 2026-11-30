Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052323;
	b=d5MiNUAmOZKmon/f5N6S41SfN9GPy+bjgHjFsrMzbzLICQfUktNj3v8FvBKHer+q+HlB
	 aZlUqd5bhm9iiKyEDwR6uR0Ht4Et5Dqww/Icu0L7lPd6sVCSUMwXfS3fSi+tSW6RLZzZ0
	 LWAMpAOCJum2uapUOy1iiiIrAHjJ/lTyfgTer3fYcBtKbxRmjKEjmziEa5NJY1HCsXTIE
	 LYcKcLG0xcKeNcAY7JxbI/sNS2Q0XRsGC+1thMChVSHEyaNFE9OM2WJuWRt3W3npfOHOe
	 7w9G/g6k05gE7ZZojr+ofUVFDnMa7DsbkKLioadKAPxQukhxcmK25b21rkOc9L4yACw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ev8rHEuwZob6V1b9ZOTBKuSMerI1xVgvw9fkNGbKiSk=;
	b=FDrzAmIyfIk3kgxnwnW0YtPkbI7KxnE4OA5XLJCJ6jYIVbJC1fMkBKKP7PNiQFUJhCrT
	 DtZpRMTUgMMcQkcmHm9KwFuXwx12CTX7sXyKo9RSQ7JIdGhvSMW5lYlRQpksMiLJH6dYU
	 dWRymeOsJCbSV9gXpn/h9aEqctBLnIBqsFdtIbUWwy/QeDjb8Um3qCIYfV278ei7KPMLo
	 6Tvskj3Vs7dtzVYvbbY49zXYNB82BP1NJT1TQYI/LxaalZw/mnB4w73LTgPsIgvx25Nw8
	 S5jxqKdLFpgdTB1LkJPgUPERtdnpLPBR90R08kqZ96wJIgtr884TdTZmsy7lSX99KKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUtSvAAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAOofN9E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB72606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB72606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fUtSvAAS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GAOofN9E
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8H0V2763923
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ev8rHEuwZob6V1b9ZOTBKu
	SMerI1xVgvw9fkNGbKiSk=; b=fUtSvAASxcpEcU9JQkb/UtD6tZZ82l8Bc4fvdK
	BhbbM8W5+UQwiF65mDHEfA2ZZDO+ih4hmCyYNHcP3bhdgxW5xYdRYWzufl0IkTzp
	WsZgjI3ibvelh//2mtP7lf6Ik6359BWUFDtgU7DWfg+uHwcdr142OnkkHQEMfct3
	uS1SE9BWT+n4xQEgNYQZfsZs8s7cJNSTiPcrI9fEbSK0cdN4Wy3kiMB931vdhkX+
	/4qjDb1bTlp30zd6/QQfadtD5joBqOY85EoduPDuab4+Ra9S1tmGvFz0lMgvZVDK
	VLuqiKqf+LLRuA2eD11GyYgSwtGz3fFFludI8r9jpN0TjCIQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsp3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:25:21 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b2fb1f981fso131404827b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052321; x=1796657121; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ev8rHEuwZob6V1b9ZOTBKuSMerI1xVgvw9fkNGbKiSk=;
        b=GAOofN9ExJMaxpt8/ZbAtFNdAEQ4tk6anwRCziRDUYfRvS5AaUFCZ4xUVoLBEwah4K
         eJjigeNeq7BxTLwydtKTk4DzjH4yW2YmbCQ6g3V6gjQig1WJ7sxXYOUEMyS8GeOMq/wM
         /Nh9C5Er4Ny6DWpNI9LELzfrKE877IL3yE2trqjtJUWALL++3oJ2ZKQEmnk3fC3Y0XtE
         K/45a8Zt3x590PN5gBUSieDv8v4OFnNMwK11LN9FlD48LJl+d7pLY7Nb3sDEOmmUcP86
         GFlyWMM1euLOAFRsHWEDRcghbyU40EaesTNkWgJvrs1OedICnYHi2362LxV97FjJmoQu
         6CZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052321; x=1796657121;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ev8rHEuwZob6V1b9ZOTBKuSMerI1xVgvw9fkNGbKiSk=;
        b=Op31OBoP9B/FLYaXLYwlURxgpHNwP2C31/Y2UY71E8v2Fc8zI8sUgcWUzY9N1ptCaS
         W6zVMRcnEfiYd+JXNJa2VCGa7dK6pOrMiOMyS4IeKQ4qoHHgiuusHEMJ+V7a1HmZTrDJ
         am+Cdd/oP2QeActYfxLwO62XrX5jT9ylf61zDOQ+m+GivmntB7DkgW6KAlSg0AKxqUXu
         1tMw+PFjofC39yCme5+V5TZVuXdph3j14RWg3pDj7bhEB8u29SDPM3+Sd8n7YGjK3e5n
         Zy8gsPzeS2EimlYcc1mxlawghpjCQvyBaMlPwlBVBYaegDKw9kV/FwCd81deUSC/Aqwx
         n0GQ==
X-Gm-Message-State: APuU4Z+0PYhL06L31PmyLHNgvriE7VIQCDq9JQ448YmTidV3ZQdWgtyc
	O2sVhLjNivU8PDMC5XT+GM8KJQG3nXf/G7hyns0CLWLt7AUF5sNHIbqksgBeaZK8vQHi256vBgX
	2upklY6DUcDCi9RSCTTbGeZqwQ8aouMhXAmSBopA9lhWWoG3GTRbfwwI4ouQipoTaj/9q
X-Gm-Gg: AZFdTZdMkXUqKEELUqkXuW/c/zghavDR8EymOnq5dETFvD3MpFpsNi7eMRPIWT4XLDb
	ErAIE4liUqop/K0T+cxpAYmDNn5Cpcq26u+j5sibkJ4WLhvtaRsW1r1AdIQWEAGWHEu0ixsHLXZ
	QQe8x5TDS/mbsA8heR5lFgZtElcua0MdHZpCppYx7Ex96DG2XVnZISUQXkLSYjNYkGHd6YVTIs/
	WQMLrU6heytVKauZRdJCmgkDAsiaklh/HjlGSUiDFzGrwq67J04TG1gFBOfICnK3CyhU8kgEaYj
	Ioyx51genD95aOYGfw32r8bctccZMMFXAEtZcPZV9jYbk4QnDNwgwGlqnSfxZnEaeXlQe1JoqaR
	fzYlpfBYFgDoMHVnlcMLOJv6/qaxSnFq0O4uHb6JRBbXiHDzpdRtRWJvZuj7B87G54inWYroF/E
	kulFES8qWauiyUS6T2V423d0JlqOO2pYgi3kN49iBh9NxOb1mZdpKSvItxRVURHpg=
X-Received: by 2002:a05:690c:4a09:b0:8b1:8738:bd32 with SMTP id 00721157ae682-8b52031c685mr122749417b3.4.1796052320933;
        Mon, 30 Nov 2026 07:25:20 -0800 (PST)
X-Received: by 2002:a05:690c:4a09:b0:8b1:8738:bd32 with SMTP id 00721157ae682-8b52031c685mr122749117b3.4.1796052320372;
        Mon, 30 Nov 2026 07:25:20 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm63615966f8f.38.2026.11.30.07.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] soc: qcom: llcc: add support for Qualcomm Seca
Date: Mon, 30 Nov 2026 16:25:11 +0100
Message-Id: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFeVDWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3eLU5ETdnJzkZN3EFEtLc2MjIDZNUQKqLyhKTcusAJsVHVtbCwD
 wotL8WwAAAA==
X-Change-ID: 20261130-seca-llcc-ad997329735d
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=778;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=BRTXy18DLBEWj2y8yzYRNJdrjYArNFRStqkUpNz8Q0c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDZVexr7CT6nhFBJCjn+1NuJcNANY9gKjFC2fO
 6tMVMCDwA+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2VXgAKCRAFnS7L/zaE
 w8ozD/9ab00H9TZCjE9eKnmvE/LvO8oajWOpVryxC/zYD2gUdqSVgxXcfwhK2GKgKDwVb1vqYzm
 OqGl3T/7kO2tE8Gcd3fKtCez88HO9Fale1msnnn+Ji4DtjLGtFe/hXMWQinRjXr6yzoK7uL5VrG
 ahK2aOkD2U/IslTNHDmG46muureY9wxRxcT67+Orlm0Ycox4XYigH59G6ohULvSigNYGJzvrGp9
 cypPMLYXtYtPTr4hkV2y3J2kzePsVWtMOHbjwyVkjNKrmi8TZp3zVGTTqfw11UAEmv4846Bsy26
 SENwLSFFCSs5i0qM+MwIO+XHX3Vw0FcxwfkNeLPjrPn3CpeAyz3kLCHuum0ibXjLbqGLVtNEFxg
 BDZTmdqGWsqy9vSNy2pcyYiKKSjv2A/L6yauHIHVXN3YAagPfHKwIEczSAgh4QOiinFB5FcB/5y
 6g5i5hguCKFBH7+2zZJnt8Uk7vU9YcIfev6wpVmd5eiLKHEm8y9y/+koptOWgGpC7po4rJcegrh
 ElfNPjeJku40TZE/dnR0vylTxNL4Jeb/vAhIzevCq3QyLsw3acWhB+SpT0EKoqA1N77SyM5urUu
 2eejykmL/1cfnh0ICZblvmT7oxa454DUwLv+riawJPpW7tODsL553XbVZsYQjscUR0bi1Ukvc2P
 jukPpW/5+AnebqA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d9561 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: KgJGL8Mb-si5ohjtQFchwwmMAmoJMW5w
X-Proofpoint-ORIG-GUID: KgJGL8Mb-si5ohjtQFchwwmMAmoJMW5w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXwBiyBsq2E/Tp
 EnVRSLLgF/WlTPwqbG/pPH7IvsERdV2Jl3XsRC8E/BTBxoQTjubyCiFIzpdLV0EILTr/pocAt2M
 mFOkiHQpJURVR6PiNsMCqKliJjbpIcM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX3xhH/MPdEf52
 EwUhnsLDSNb8ZQIauHYh3oSEfNesjH0Uh8LBWwp1nkyUeph5cPoT+WJ0Iha1UhCNr57yet3NGii
 sm2zhwfxcxhs6CxkTQIR3JvMiEZbl4SOUUf1R3TyV8vVBV6yR8wdF7hfhk8Agz+/WET31CH/eBK
 aejUutR67Ib5bBqw9tVYfnwFv7QweD12kHJjA4QLq6XGZ5jFp1MX18+RJ+v+bXelpiujzKVJzar
 MW2dZFrloVTPNnVDjVWX7Q2A/Ly3kyfz7u9XjCPSoLsIick6pGDsNLH9xhjloPgZk2JN2shfw4M
 mH11TX64yh1bLAuWqRG080guTg9/mp48SkM1sYh1I4MTK1JUs9OItmDE+Nt4+to3eUgMtjQnfCF
 I4Mta7mei1bm2NCbR47zGkEo8gJxVGraE+TtUDMheb3M0a8vI5L81K6xlv6zPAEL1QrIJSm4kmJ
 2col44g6TmK+e4N0gZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300061

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Document the LLCC in dt-bindings and extend the driver to support it.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: cache: qcom,llcc: document the LLCC on Seca
      soc: qcom: llcc: add configuration for Seca

 .../devicetree/bindings/cache/qcom,llcc.yaml       |  2 +
 drivers/soc/qcom/llcc-qcom.c                       | 80 ++++++++++++++++++++++
 2 files changed, 82 insertions(+)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-seca-llcc-ad997329735d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

