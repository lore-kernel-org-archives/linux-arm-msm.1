Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871857;
	b=jVDDyHVqLVh3fhn1AfWK2aycOXsn/cKhGQJezmrOTnzLcDxi8nWEAi57iceXHXaeO/fP
	 spNt+mtQZp6ru0JQIusXO7ug1IiQo7r+e5f26oppMDQLVyouFhRNn8L3YfDrM/gaStJau
	 sazdnXrXzSnDJImqv4JycVYdzyJlUSEaX8gV4FgwjmQ6yO35JabUeWpp+agQzXGBXOLiO
	 +JAYSwh+CqF0+XesQG7KckBuAgfwRycejaK9uG/PN85wSBDqJrAb7HPdQeo9u6u8Xsqpj
	 C6VvI3sd16l8IMtJUvrVtNBI6OK/3ZAjQvN8YpmwLe26AQ+BBFUGE5Yomo6lb6N7/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871857;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
	b=w1Ncf4YimkO3sJLZSA/qCiLNIfdawZVfkwamxKZPNXQSsbs40nG4n3Ni1khfxKM2KPU1
	 DfhogmMzC3CeeZT9tISwARtcO4DSfWJmf0FH75MoyQCtZCG+5JjprugrSJhFeiFLv3f1C
	 hTSHFhz6KjLWXEai/5mfCbutVJAx/gaJtPj1/tbPfEqYTux+rUckYNAmv1rnYU+jxbcFn
	 YAXJuac8uYqNgZG9BNQBlIY75vOYuI8vjlUWhQs+XELDkQBFzi5ubo04NYsXypke+5xkS
	 s/OcwjRQD8C69lIh/KrmYHQ2NLgSns5jIB0Qt8Vkk+9TdOOqeg6Ngw/u7Om3TUhAdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ygac4Inh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvrWe5vG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB70606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ygac4Inh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvrWe5vG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LemqU218971
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUK
	FYC/5rXs=; b=Ygac4Inhu3CSw9T/5l8IJ0tD4Iz5tK7eZlMEjIyVFzFMByCUZWQ
	u5s4HXqGDy9po/Y9a3pbu1kNU3soUP4EqLBUzoJtapCaZ0OFnKi1CGKOMWxG2tdl
	psy9R4XvF6g3ybSofCpHW9mem9r8CiuF1m9LtOMrzg2qMtP6Q+Pq2XO0WF4xlkuS
	l7x53G/lD1IVEwQcpXfMFY3u+mIEMWVTN5kFRHthc23D5ySIs/Th0uFv35QpeDcd
	zCRFJBYD80ec/230J/3n7+PtcTBxpRv8fKMQg4tCCd3VL+QPzhzt5lY3yFYTPmch
	1SOJWrKyNiCLWOvIJH0RORJmh8uMr9tHOwQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqjqbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38751f8cc15so2901704eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871856; x=1797476656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
        b=IvrWe5vGyLV7O9N9DvoVE+k3Rk49ZpYhvxAA2E4+DbJKElkIUdJH6A6CH/48wV0Tvv
         pm1OV7kqGtyRN6hqswVEGvQ+GxC7eXpRxkPjpn8eZ92MVk6ksBUXUdB+1y+ru4bINe1h
         WmbfBAKE1TBktduFPmhUnk61DHyCbSm6PBvk1Ht8JKN+s4IoLQUVzgs6HelwzsWhZ0gf
         ScwslNBmud5ijJ8s53Kc9Rtf7LNut/mqX7tkevJN1+Yg/TMQfdnfQ6OrTUeibFiL3e+n
         rS64KulDy0fx/F6tTcD3niAo7xrNyZ6xExPcYI2dIczlt4AU/v43mwfQMacu8ero6Puw
         vyrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871856; x=1797476656;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
        b=BsZQ3/+XGNwp7o3mXfoyc9BJ1wRyetDSCvfqi+miJlOgTfKshMzUCYm9S++VM8xTPB
         7bZ/a9l/tyEnExpJVSuCHwiMLTz73KSFlH8tqHsaSdsR01HDoLoSKTB/gigJuNwXSCDS
         6OTcAkPqgfhc5gdvWnKopLCmYGUXDtD1gRBCosZim518ZnA8ebVRXS1li+In39O+cqa/
         7bVtL5Sbc+OWkKKl+wKpO67T29WMUr5MZExrrFc5fbAAClUl4qacCyQs25xQ7nHfkqPi
         BQ1Uf6fGR+GRd5bY8tjtaFMnkVmLLZc+Yf9pPqsA6YAVnOfBJwdbqV8/vMFvzJalKbpy
         NJ8A==
X-Forwarded-Encrypted: i=1; AL+hErGE2RLBDFq8FhQgZw07YnmnXcM4C2i5bMqE2rIGXR9Gi9lAKxWnLlRkGsGgZgAySqxMWp1AE0myvqbZ+V4h@vger.kernel.org
X-Gm-Message-State: AB4q+uFoY1nm1vVL0Ut3oKO8GSNdA6tuHjRJ822mOt9n9AzXZg9HDj90
	k722lA/WxAY4HWRusu59GtGe1Q2ooA/JYVCNNPyMf+KwX/iirKthGIQtk8cq9G9NEpq1dagi0CP
	pMd00/1Y7DVtIiKfWN/rOvnnciY2BVpWUrxzf0eLctcT64x9Jhy4bi9Klz7wFVTS3NfJ+
X-Gm-Gg: AZFdTZfTMUHuHP7Bnvj7GuQRHnaZY5biDW6w0aN9UCDym2b7QfHAYhIgdSqeVXoEeDA
	0R3rQg+tjYWR8u7kufVRSz8DUelJPTYj+WbhvoaUncOz0v1Ci86mUDqzSzxM6VGIyznmNzHA0GA
	fN+jkP2bElqzv1/cadS2hTCAkzx3wWrKHpTJN1Cci/KB9bHmRS/e9K9CeuO94357RYl1kdYTZud
	UVVN9XLPelUJ1zeh2CRNQGbPCACTSRrDCmGpS/ib4qKvrwTTM/ahBfuiGvXY4XZdwquRNf4kwuj
	52fzGCC4TLWdxkDAtl5VY8YgaSOp4lxam6lPbetE+w8E7emtv4f4G6NGbARtZeHki2J4VbYYXOW
	nNNu22PSEPPUFhA9fQrcSfIk7k67oap6P9ZOmqYZ235ToZFfEIVWaYoxZVTDkCPvIKBm105cJVJ
	UXD/qNPsSOiUOP6Vi8ksHzKdQMzN0UVYof
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr4042397eec.0.1796871855475;
        Wed, 09 Dec 2026 19:04:15 -0800 (PST)
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr4042373eec.0.1796871854930;
        Wed, 09 Dec 2026 19:04:14 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:14 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/2] soc: qcom: socinfo: Fix SA8797P and add IQ10800MD SoC IDs
Date: Thu, 10 Dec 2026 11:03:56 +0800
Message-ID: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a16b0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hsUIZ0zCI9tBNbYca6oA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: xfnnascP3RHVIO6bAaXQ4SQOJvlrMbQU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX3AUiIjZxpPhy
 tHYaAFLd+JCY7BEGRiuq6pHYwIJa93oxNHnVSvbpAWlBBkYs6CJsul5P1jf798NSRPN4/MjSC/h
 b+hQUwSQwqXs3achsqZs5D3EBkOce0U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX53EGGq2tlXf9
 W8A8bdHe8KCxIVA5p2UhisZ20mbPm9g0KmOTyJZ8JA9z+Isran9c7m/WM0fDBnMpwoQI3sPRubf
 knWXBM2raaN/cZAGBcaNnhEzYWznfH8DNlRQWDBFjufk6zCGIdSjea5hmOKTn2QZMjZ1ueLW5Ql
 WJlYC8XUPFt61RgHErZJDpVF4rHbfYWllUKeQY9nvKKRiOCE0Ufomo5sNmIFtDRzA4+Yf6VWtVB
 FBiCX5lOa1hKy+KVA2SaZZ15xUfiXlBm0a9gkWSNICoZCgxgLfF9WN5tXP+lQKsylC3zhH2U3Kx
 cteqMJeOXeWC7dlGkxVXPGTHgq2lu/4EWP4p2u1mwjCcKShH/Aq6ImVNLgukFcHObLQEWCCFYZq
 gNk9waPMx19W7LNOdwGHd7S0Eo8pIO3cX3ZKHbGIQDlectYWN7+dqdqzz77DFTG95VoSGfL8w/P
 wFEEtAZg3BscCbwX9JQ==
X-Proofpoint-ORIG-GUID: xfnnascP3RHVIO6bAaXQ4SQOJvlrMbQU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100011

The Qualcomm Nord (NordAU) SoC ships in several SKUs, each reporting
its own SoC ID through SMEM:

  - SA8797P    648  default chip info variant of the family
  - QAM8x97P   690  Snapdragon Ride modules (QAM8797P/QAM8397P)
  - IQ10800MD  798  Dragonwing Robotics module, e.g. on IQ10 RRD

SoC ID 690 was added as SA8797P, but that ID actually belongs to the
QAM8797P/QAM8397P modules, while SA8797P is 648. As a result, boards
with these modules report a misleading "SA8797P" as machine in
/sys/devices/soc0.

Patch 1 corrects QCOM_ID_SA8797P to 648 and adds QCOM_ID_QAM8797P for
690. As 690 is shared by QAM8797P and QAM8397P, socinfo names it
"QAM8x97P" to cover both.

Patch 2 adds SoC ID for IQ10800MD.

Changes in v2:
- Rebase on next-20261207 where Krzysztof's cleanup [1] landed
- Merge the IQ10800MD commit message into a single paragraph (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20261114133304.989635-1-shengchao.guo@oss.qualcomm.com

[1] https://lore.kernel.org/r/20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com

Shawn Guo (2):
  soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
  soc: qcom: socinfo: Add SoC ID for IQ10800MD

 drivers/soc/qcom/socinfo.c       | 4 +++-
 include/linux/soc/qcom/socinfo.h | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

-- 
2.43.0

