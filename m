Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805637;
	b=kKhNPii9u/JnWCMs+G2UeJk2BNRK3uxJZJ0FHhKQ2Pyx2PGNzWhaNy5DkQlmUwV4lXjC
	 lBDEf/IrZVZm66bB6/n6ZoGYqjPi/rzxOMHzVGLHsb9QIvh0Ka8r+75zxEflWxgOD1/pj
	 c7FL4UwvtNJqOi3LI2KPYrJDjrwdt72al8KLvTig6hdtH+4ixY8TyctBTeysRn+3G5S44
	 sTzAK1PdaFPDrUqFuPFVs32uSkoLp+g1UkvbaHJoQ0FVfjjJdU/+qjWE8qiI4S8WIPRqC
	 Qg8NzoS/eKwNSumXZIwnTZ1jTUvVnaQrccO6JXPXAFzSumJshGl3yxMtEO6o/ZTBDww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
	b=TyePvmBw3AFBsKa+tX8V7XooHuoLDZu7x1aIx53XnEqTM1o/bJ/ieFm6Un/dCYRlUbxv
	 uj2Y+szv9KDroMAfZ21L5m0vvvZZkGEEnzvTzifHEcncDKFngIm21vh4q/muv2TJpb/PM
	 0zmQm7RHpo+yJ3xRrAlqRJs/GiPdVMHsk3PcCPyBvbb/ga47fnfl3SvThzqQGL7KWFqbs
	 Sdi0vzYHKBbE9UXgW+EfnY/gOhRSz6QazMfAuYpsYiB6LDAendWfKMMAs5z+73fBscJSV
	 wG2Ubl/+oJ8mzsB4Gx7UtrRPDTY1CNfUWu/WWsdj+ZVowah0ULgGM3ZF90JBYYLebqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsks0mCm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZBur+cw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845EA606A33F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845EA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsks0mCm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZBur+cw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aTH31111182
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:40:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5+J9NyRBidYAzriZaP5HZL
	ScLAi8Ust+GKqXHJumuJQ=; b=gsks0mCmGaYZ8UUN65wJksWutFBx2f4ZAwJMpR
	Nj1PoRGf60/PjNQpep8Sk08700L/3rE4GywJ3hMW/9Y2wy8TaE1Nw5Hspl6BMmfL
	Lt+I5TmUQAKrNIdb9CSCuIx4qYp9GRBDPHmNqzOLrLFnrrBK+QQLC3lrWIV9Ds2t
	ZV4iOOx/PJ92n8kSd3DFO4P/nIzrcJ6qDvlnDUX5+YeMkLxKG3/bE8sh6QQYW/AV
	IJBGDCN4hThf3+5DqZHdBpdY7PtYVB+vGEZrsVgPczOZpa/HSU2DOQViPB3WPVAy
	zA46wJRQwBb53Kx9a4v08yPz2bpiR4DLBf1/ksNqv85xFKJA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1ap1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:40:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso5259545ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805633; x=1797410433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
        b=GZBur+cwXyXWb6X3fD+W6lUWclWXNYK63uiIyEJIHD7rgPMG15KG4B9wp8jrPtpn8+
         xMxz1fa6Bj0j29TpPjGPzzU0DkYGa5mcfeKXPoaPKO/6llwao380n4Rt38CSEdXp9iWm
         ZhhK9TX9CauJ6j/dqT9pg6T5hWFOBMRr94t3e5t3EFxTFL/CsQgfRBluFcWY9M3nOi9E
         qaanAHyXcNIqIuSkpEYyFl2O/doX+6DQBQes40CnO1pFn+MR6WSwDQi5GklkCXydXmOW
         ZAm10L1YK3S+H3tOGUk1vbZWJkQ6tclcUlEH2zQC6NtnUvsPtIg+q0gKxebcgBMyKHfR
         yfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805633; x=1797410433;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
        b=TsH34twSNp+ZLsWZAFsbHkXcI1L/wWdCBAdL75dgBCWZSWpERRvgjBhnnk6TzM7MLb
         BptoUBZ31lKmQwqaFs8+EEk4c4V5ITHn3AIvlo3/veLAl0Plx0+5XqDM+hFX8iN1Xx7e
         moeltqlMnwaYBxjk1dzuRlbS3pSeghRKX/8t6pR7LMHHWyF/VHwu+lKdEyCCA4GU+vue
         xVKmeyBZmcZNMrEpLpW1fRZg/lFbX3rl8GGwUen1SK1aXfePZ2seUFg/GF+KcNQtWpkE
         CiIodHm207khYrpIeCQWhVdyxMR9Jad50yUBIdntOuBp5goHnxaGjYvHIYYZGcDmvraH
         IILg==
X-Forwarded-Encrypted: i=1; AL+hErFQzsAtcRVcK1xAwlHxCvi2EhAelCuPTyxNfke7lzcOSgOJynfRcYtS2lrCwhs+oaD88Ig1PJV/NjTnpW2U@vger.kernel.org
X-Gm-Message-State: AB4q+uGnUPpkflzbDsG2n00vjSMOaG01S4gyi2Haz2JLJ4CGlh7jN/gd
	2cRqweBP2YtniOruUo8kvF7y+1KZGfTZbab6iik3cNjOMyRIW3gm6i/QaTZ8t38HHKa+45QrFff
	8op0e/U87HxaRHDQtrWeTAguLfHd41PjGjVgyj/JxvuI9n0EPNzd5UnuaCZGTeYpRgrTA
X-Gm-Gg: AZFdTZcltAv5/7Zj23W/+jQtypst5gCxBVxf5PX0yzOKdTg1U34/0kWW9cEZFnX2B0R
	u5js9lXIUVRGEw5pMWNAAfNDUcRkeS23IrO5nAztd0IVAQsozVBusUVktROBm4ddKyZkdg4WIi8
	VKJfvWAg4H1W0A9gBd0tdraSX4dLDYyy+JBID1Ezg7/PMO5j6qtHFGgh1j3LKtYbAZ4wIy+xI7K
	XmVtv1gpC66g7SY6gzORrPictA+gnhfYfZtHg6B8Jxbixye7iHLQbAjhSkKd5vh0VHg3mqlx0JA
	CxLPJB9lMrNkx8Y9e/QynN+PPQhDaYy09VokIYtzUd36ru/aLzcblpIvbVQMO+TEcbK++Tcxm+W
	vDK1kCCMl2UlksWtv36rcJ/jDnIui+JG0kOFsPJfx+LMgQOwQTLBm5liJoWsd673L0a56BrhnX6
	MWsraqNNz4I8auJHksc6qKhwasCTQrvNGc
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr24917485ad.15.1796805633369;
        Wed, 09 Dec 2026 00:40:33 -0800 (PST)
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr24917275ad.15.1796805632892;
        Wed, 09 Dec 2026 00:40:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm11477205ad.55.2026.12.09.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:32 -0800 (PST)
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
Subject: [PATCH v5 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Wed,  9 Dec 2026 16:40:13 +0800
Message-ID: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 5JBexTeFRho9TECy5Trm_2qpFF6rWQ16
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b191402 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fbWrLbZvLUc08MCw8dcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX4qg4kHeX/AIU
 zSnUTmgvABERgngbUPg0JWohbBUgqB19qPeOILhzWIjaoWjLy8gOjrtHOQRDkxIp8TCMbq6VFCk
 LK6eP96pJ4WDQi2iCmm+uYovC72LjFn2QMMX25ZpdvUUlvoCUA1MNDJPvOjadvQ9PuBKL7wYwC8
 +g77i7Rmrhi0YEHATnb+LKsJKrinPCWZdp5D32cWQarFhSOEwXfy+VliD3YDFtcdd1UFkoLH4e/
 z854oM4IdmYVkVx38Mq5E/z2rUlbvVLvr9Eqldb85eKnBQIK6Ai+h6LhCPnJetCDcWHZNR3yPTz
 l5MQ14UOuqo1h26WqurqQFkmqfIAaa+iV0U36qWJkpVpgx00RHxaufRSQWa04eB5ms278Kjh7q+
 DKYH/GU2XLNPkJEJn79CYUfhvdOkbe2QiNphz8GkMSnwYl5gJwXkREHuvx6WvA3JajP7N+EYNgL
 zVNTXQA9AmxmMyxP0mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX31610kQSpaWh
 pJHEPXR9Q2oa40bJVeuVrBiEjGx9ha4HYf9Kr8o9ogKq2ZXM9q1a3SsqipzMpwYdAh61rKQ+och
 HA7M7H0E7etTm5nvbf4t2BsDM9EBg6M=
X-Proofpoint-GUID: 5JBexTeFRho9TECy5Trm_2qpFF6rWQ16
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090030

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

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
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3081 +++++++++++++++++
 2 files changed, 3082 insertions(+)

-- 
2.43.0

