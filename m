Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846415;
	b=ZcdRvlf9zmeCHRgNqquOHfGK7PuVj6ZhAPFMLIxhOIw/HqLG3/U4lzpGmvt8TpanIB77
	 hpX6NGW6vRCKyvfriQqk+wZXFLQcXwDZkic5QXWCullvRfBMAgLGO/2xxWmVh0bmVYAKo
	 hyM4q0mi/BxmmzfDPPFLHZWg9peXyXBxG8MPKJP3OUIEHzUlPoJuavzehHYqeZzTvq9rO
	 DaJw1W0FHiHcNazTz7Zyc3vMKr0Dezu6Qezb5JKcXHMY5wUYffpqjN8m4rJwQxlsEJaDy
	 81GVAWAbyx6jPWdi3rzOXB8idLb40kvoYzVaCnLGKigcxR/z+cXLXHqO4ZdMeLAt8mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0ZdzTkp9go=;
	b=m9YP5wPGRraDyl5gRmE8CjgEzkFh2wEPiXZaL+yulsbCYfrBn7RGt7NgwMqFhluPJhyD
	 RvVRgU/M0cj7M431ktGYAN/e0NghgfE/OQ3KFEe7B4ZcL+vEIHfZvxCJy7cgmwKxBC5n/
	 2qkwRcP1eD3+wiDZLXUxX6mu2KZZp/B0z5Y0aobYpJksM9Bruv/ydjCEzEMny7RusMy8A
	 61BIzELRZ4RhzeTbdV/tCU7J0kb9COQFteb0mEwBwGC5PgFRjah0cGg14C0j9W1PWyEib
	 DFEPiv/bWet/utl2HUXn1jjIvZ/g5ikvV1qLw/b7nfaQbGrckU+h6HQMEVjJJGx5fRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NG6nuKN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg7hm1Dj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06EE606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 20:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NG6nuKN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg7hm1Dj
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8Pga513613
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 20:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0Z
	dzTkp9go=; b=NG6nuKN0sXBRvejlRutKXrXjFTDc9bOyrXotlgUOld2SiNMqLBC
	Q/Qov3IFRmtueBRhggS9PbuCqNN89HMVmBzxabMssqsHkMer/duQctjQYsj+fF4n
	wQpU9AXJInqOv0OCECB1czzIP1r/HJmWoGL0YTnZYeeMkA+1wBC2JHxz6JiwlGCD
	j/2OCs5SpihuAkdS72dvPGW+Hxexyjune+fN44eQxip+cdlv52sleeoGbrje5yeB
	AgBW45/gGW7lw7B6lVFtGnAVVkIpoYJyLZnJ2/q5AYZrqFe1TQ3BleH3qAw2W4Ci
	CGaEWYnAs+Th41DdYJEELVO3Lk4tO5ykjuA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0f3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 20:00:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso661233b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 12:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796846413; x=1797451213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0ZdzTkp9go=;
        b=hg7hm1DjKkA+Jml8MFss4eVt7JWOvTJ4JJkG0L4X0vQlWxIGgS7PujLGqpojnJyKIs
         1/d8M2KBPC9fZhxs6MkZu+3wPbjrBMCDQRi62AQcRJ1LTd0EetV8RVxBlphm4YBesZ1G
         IcheXgd41sT51isRWcrj+raIGFnTevjMEYMrYXtEp1Ttcf2zBHCZhgy0JnIL+xyXZRI4
         okiB65iQinysTq3NDBtXuTSHIlGjAs8HubtAZd9BC6bK62ZrMAGF7YC1TS+G0xL1hn3z
         e4eU+JFsEkwLmn+QlvmrTbQn3gk285lrp8Zm/z8c6s/V86Yh7Cc+pnBOyxd//x/t710s
         +lfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846413; x=1797451213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTL2hkLVVk20paX2YttdxlPeec4vj259F0ZdzTkp9go=;
        b=Dw4HzgGrDzk9AR+ZSEa9lPjpO4ngGM1muR3NXhhMU9Qe6QO83SRA78lX47eOMI1Aph
         Ka/viCT6rAQ92QkCwvubOuzV0IvC3qqobpuGVtLYl7qkSe4GvVTVdmDHxDEJpt20ErYq
         8pgDqCssK8eeQITqf+esEfCXn4f9EydP2pMqdHM/P7I+SunW3pZrd1jb9+snU6bN+Qc1
         JJYul4k2JW4ojfnTAkyX8yKIVt7jiwQoonOVVg7a2AGSfyyCn3P6yYXPubwi4/ZI/slw
         45jy+7BKPVYK6XhKayX2tKRvrUn6YXeMq3DV2nUmvihDkwnf6XzBQso39qJBuV31Kux1
         dp6Q==
X-Gm-Message-State: AB4q+uEgsU4waSVo7qDGdqds9sonVXPd7y3Fsr3yx4xHVnBQXWA6cNi2
	w7BZekVEsLrfo+4mgI0aHx2d7nwAg/UYk36eTIxyidRzQsxb0V7UhlQCYvB0Ps2ksEDni0uhkXn
	CETeSeg97zo8ikquyiuUsvPbnv5xAEBL5CEP4NUAx3CIO6tOAX06lKyrYGVKfyXqLTQDuz3clyH
	o7
X-Gm-Gg: AZFdTZcSj4o8Oj3Dyicw9A1iTntCfDW5caR6heBhRk0ES1a/QUnC4uCCgZjMgGg60fG
	MnxrEZGLQ5B38Fb5rMDebvBqnGM8tUAR61gbljHT20JfhUK2Tgolcm+1Z1/+oJWac8G4KCUJnUi
	Zq+TEVSPUS8DP6eTvldQHij5liq0zuhoxXN/QOy5OlVNNaQsaX+o4EM86BG7YiOCpy7eazhgBQp
	eqRy9hS0iLAVV8zIiN+sIhrgATaxU5W6DxzZrR6hNBpHOpfTeWj6r0zcMAGHTdRfZuHvdjEefLM
	sDoBAJvuxj/3GIUZ4QtBOH7qpmembf2BiaNDpAd7Cj+08onJv0mEvPcfTyB+o0U+QsXgatBNv8y
	lLrdFxUbphBSRnqbLkT8+txcAuTmnDjuDZwhZC3PvYw884ojbPy2+HD5o+xPXJskJi8o/5tAxqk
	VSIAN4+AofZVwfrp5bMnsCrl+gZR2yG0RmF1ZEB5ZBBegRcHeynsle0z3l
X-Received: by 2002:a05:6a00:8c05:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8e4fc865f49mr4491243b3a.48.1796846412428;
        Wed, 09 Dec 2026 12:00:12 -0800 (PST)
X-Received: by 2002:a05:6a00:8c05:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8e4fc865f49mr4491204b3a.48.1796846411773;
        Wed, 09 Dec 2026 12:00:11 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc477381sm2355024b3a.41.2026.12.09.12.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:00:11 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3 0/2] dt-bindings: qcom: Add Seca SCM and QUP wrapper compatibles
Date: Thu, 10 Dec 2026 01:30:04 +0530
Message-ID: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: Z_P3LB7GTC6uAVb1GQY2LHxi6Dp1FQ9Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX1HsSk3bvf9aQ
 cjq6MfBgIb2jiwNZ4iyH7YolO3EV3ZfTqoqvALkzi90C8frxPlQDGFur7xnbU6kkkhPqHbX1hfp
 1MZEgizSovWuwVSq28qIjyCDeE/pp4Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfXzF+PfSGEvWu7
 K20RbA9l7OrQf05/olmoTZ1FXkKMdOzX1d+knPJ+7/Jx9ND/Cx+mx1lgMGRtyAejTqXuJKsms8H
 FiAkgYBCm4RlM/pCbAQNgYr3KkntKhCYrqajxEp4+Zm5607fp5UYFM6TwSsdk9DycplG9D56g3E
 rYOeyQQ0EJva7NOU9axSjR5DsMWnok42tZ7f4xk5sRKU6cc1P9xFJCpBUINFAhBD5/KYhnoVRfQ
 ZFrk4h1dkhZ6NOYlf5/ht+3y5V1eemogk/LNFtrHfzho/VI138d2/aFlTvw+FJY/GdbpqngTLvx
 K6NDpxl4wxKb9Rq1nPAAS02hDb1dqqLCtDwNSBl/MGwEWL/DsAJdYJ8L91nnXqf/uEjob4lFl0l
 1mjRn5DJJDldKskTHGgo4nCp/2wHkv+vBHBXV+Ug2UCW2OfF171eeea9JPBP+/asEkxoQRwcIhZ
 iY7fFhKmnz70xGYxKIg==
X-Proofpoint-ORIG-GUID: Z_P3LB7GTC6uAVb1GQY2LHxi6Dp1FQ9Z
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19b34d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090075

Document the SCM and the firmware-managed GENI QUP wrapper on Seca.

Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using these compatibles are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses these compatibles as documented here, follows from Bartosz.

Changes in v3:
- qup: use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)
- Link the Seca SoC and board device tree series, which the SCM
  binding was missing (Krzysztof)

Changes in v2:
- Send the SCM and QUP wrapper patches together (Krzysztof)
- qup: fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko), and explain the qcom,secaau- prefix
- scm: use the qcom,scm subject prefix

v2: https://lore.kernel.org/r/cover.1796219194.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
  dt-bindings: qcom: geni-se-qup: Add compatible for Seca SA8787P SoC

 .../bindings/firmware/qcom,scm.yaml           |  1 +
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 2 files changed, 16 insertions(+), 5 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

