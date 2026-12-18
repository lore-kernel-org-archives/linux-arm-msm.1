Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582354;
	b=QiiPNdoOAea171Zxpb6aAgxVjLa+BC6Y8ILQYr0eXMg2EHRihg6RjnpgLHROyz02c52i
	 0xIIQ65nWojIAId6X5+PGnaAbdPSI53Mewb2eKlPp45tQwFmAHzDOLHHfHk1hLooIBjew
	 IgrNSogqV3Y4jiryDWxDXICfnz+sM4cSRAu8GIy0T40UgQ5/ouvMkRIvjZJp2WnVuSzF6
	 Z23T4y19lEuaZFdGPuCwJNk79RjUlchKUM3loZHNXdspvGcjMgg0MyuMmgSH8FpEbf9YT
	 hRGSvXXYbjzZgwHeIOEsk5r/p4S9IJV3LBHRBy7tyulSfunLSaFoaMM/nxSFB0LtKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
	b=u77FH80NKW+EXdw39qS/Eb/BCpZLrHafq1xX+eaOwSXhH6sUfkjltaeuLTdq4aZFwOFJ
	 6QwwlWo1sCjJzXclm7N7NxRWJ3Hk0F6VJrBFO/ynz42hENZxsDnEm+6szoOmchM+oahbX
	 jpkevO7vcvLXyWI6R9FdR9H0DAAtHWYNAv57mVqFIz0qMXirhMbl1OS3hqaiuAZ+JpmYx
	 F2x4qFTcf1W8IL6/j+Ssn6PRaZZL7g/u0NaIUlo4qmYeg9M3ZRhBBrgWYez8BucPYJ+9K
	 /Dkpoek714/+xU7tkXOC6AT0dBO13sIVuf3eAN0OrjcV2ZUOajME/m1rdl875z1a0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT4UDW5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QuzhM9t4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CCE606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CCE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT4UDW5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QuzhM9t4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7Sn3189162
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:25:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nuux/lYjdQzoqDlYiG+xVP
	UEfaMCkld+TKnngEl3Z4M=; b=eT4UDW5fvkN+lbm7vGUlR36EitnUAL6cuJNeEO
	+OGsA57bGcgGYUyPZrnjNtR7RKq1wRQ33NFkUHngCdhft/a+g5MDC1OQq1QPD2H0
	a14VjRPGDvD1C8k0772pag7xgkjSTFZcOqsxYso53hCHiBjHsYv3J1Uj786J4Qkf
	sHKyc0976cKMfPRhjVTP+nG7cd6KONA4eVhmRNkZPu/ErjtaDq0xCC58Jj2wklRg
	8KNqyzCNIIzLciokZMAvc/iDGtBwf2QtVxgFK954h1LYp53U5TjjZ/FctYb8IZA2
	gowIs9rBzU4TsXzuqOv6yGUtcJsLap7z+asHz6F+YzsUooXg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313932-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:25:51 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a486ff73aso5230927eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582351; x=1798187151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
        b=QuzhM9t4MzrUHXTAGP6Gqq5y1YqLK+MaBQAPyL1hTp7XxBhBrl+W/xQmxruVPgIu7X
         lG/MZud9ok/dH85BAnysp24BR21smeDiSBiIpQeb/6/KdIhfDT8qpnP9ImiBOypotql8
         0EutUihS5rXnIKDLiqMCZkU/WdLG7MHrXiJECKcZOgbFt2U40qWPII+YzvLVZn9MUPv7
         IXYjr44AGUZF0TG/52/ehowFdVP1kMR/CUzR8iuhEpXRChNeA0FHVJc5qThes8slaS1V
         kD6ckGIf1SWESqb38UJ3Or7BadqFa541MjVsWR91msF15Bx6jw0etjftMO/Wt1a7ezDm
         00Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582351; x=1798187151;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nuux/lYjdQzoqDlYiG+xVPUEfaMCkld+TKnngEl3Z4M=;
        b=Iy5ra8DgtxYcWeU0RK34G5Rygy851IQsibjpyBtLO9gcl6k44wtIteLfXTLcWRPYp1
         hBnmnPc/vVIU+j8CTSTu2AgbJRK8hrQqEbbCrfDQThQIgJi9TQNCThLtdDdRSmQSC2FO
         qx0g7TpalJBbXYIWBaVv7vf1gaYu32gXmTWqbwSVpJ8hjjobBbZ01ggPo5eXFftGphaE
         CuVrgbofT91eaq7tpSJrTYlolpN4XCL7nC6odCq1m5RUqPJx06Rl3r2czl4m6t0lu/GV
         g+cZ9N3JCk+9jTiRXdbf2RwLsLUYfvT2QtqBsvkvf9RTNgbGuA9vXam1VplJqWX42coh
         Hv0g==
X-Forwarded-Encrypted: i=1; AL+hErF0NKF4kCdSnbxnkrkvL30hJkRnDvX4VfW+pKhts8ETY7YbhDArjwirQDdRqyhqPD2QkQ25t2SDecKGJt1B@vger.kernel.org
X-Gm-Message-State: AB4q+uGlV+eipzCSGKkUTd+NbKLEUIYq6cwHmRZgAWyAB9D7w/K9p9yu
	zYWGyXetx4POoDRkdzqY4MlVW9iA4x/t1qFYW4V4X0IUTR1VAA3FkX2/YnWP34fcYwDWDyk6Z1i
	sniCeHgLi8S4eqSmmTqtbAkptNUsGqmC2d8HMHAvWfEpJeNMknVfWNHS/XVciFCEzEAo7
X-Gm-Gg: AZFdTZd4h4ood3ZXyQ6AfRADLb7bIpSflOridHePEug7cBukq1xHfIsLlhCDnsB4Dcw
	wf+3kR1z3gxwsXYzvosadMCtNolYSn6dZ7hxOq3emnTI9b3G/L2tqNAAG4JRT46il98hw0SW76A
	ckLIOXEFjdySn2A2kKEsgdM5YZAY53DELmI4oCC0p/HIxShwCsK8/B9EUBBZvIbozQM/O4RUQCr
	iE72vROHF88YvhKagRoZO34UAmIy6ZID/azEMaLF2+D6GcqUHS0hqlpYNicATR9b/utnC0esls9
	z6IunYJRJYLikevrWhR/WkCKyQitYRoHsALwNiPLMNTUbfhL0o3Zq1lVJ17NZRJsBMjn7ZwlOLV
	EhS57cJYJJDGaR1/SEapm7DH9+y91yhvq2+BgFMH/5BiviUavngP6ABZ/8UMTa8OHZj0Gj5Gv8A
	Y1/B8e7LUI3NP0A8xY2T/J/a1TGAyZcTO71eAWJGrsoXA=
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr5624268eec.12.1797582350729;
        Fri, 18 Dec 2026 00:25:50 -0800 (PST)
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr5624237eec.12.1797582350204;
        Fri, 18 Dec 2026 00:25:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm29267944eec.22.2026.12.18.00.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:25:49 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Fri, 18 Dec 2026 16:25:25 +0800
Message-ID: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX4Z/VLVFV1S+t
 sbz12RWuVvGxw9bKnDykWO+0xniGq3ulD0+2gxS3zyghPwKbUL8N6YJHEWysr+B7Urj+UpYqPot
 I4S8Hf7GonguP/imzdcS4kq3ROZwBMs=
X-Proofpoint-GUID: anNcVrbm46KNwKhbPK7l06HeHlf0V2u0
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24ee0f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dOfCPqv2FZZLksj_bNUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXzP8MgIDZfVXx
 awiT8mvYHTLWMt+MVqZ01IFSj4B0P8RZ3tnHlGxs3kZv/QSfvIWcvMqECy3/Zsw2bbyG/Rw4aRF
 JBMJIcvpiW0XKz0NQcu6y3zjavETgSC7BTU77czu7Hl+xoW9X/bKVw1/8P30JS6LmpWis0RbCLn
 JoWd4NpL2OMzjk1AaYKKpHpBwMg8eU5hxkQ60tL4kfItHc2nN1qjpdc4L2g6vsqfEf+jZnYJxAw
 lzJWLYCzctVzVfUoDDBskjNsAU/3SjvvBi4Tl/ezSnj3YLPLo2tzJJwSZ1QJysBpNvp1mgeEHZg
 H78cFTMpYTGUjyw860v7gmQurxan0zf5Jjb2O3klBaNn6EpnQaUBURguW/ob3EFM0sKh1Y6HOTV
 rX0HMUsJuq1aADXEBnIJIA9Pd/AqMFMeP4iygVNZEZJjpsE8FVJuUKmrIW6I4GncTx713/chxq3
 MBI1UuAxcXkNA3eaROA==
X-Proofpoint-ORIG-GUID: anNcVrbm46KNwKhbPK7l06HeHlf0V2u0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes for v8:
- Add labels for NSP2/3 TPDM nodes
- Link to v7: https://lore.kernel.org/all/20261211041204.948381-1-shengchao.guo@oss.qualcomm.com/

Changes for v7:
- Add label tn_ag for TNOC node
- Link to v6: https://lore.kernel.org/all/20261210035442.762233-1-shengchao.guo@oss.qualcomm.com/

Changes for v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

