Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116699;
	b=Fw/YVDrTr6sNtjnAd4BM4K4H1r26/dkhqxkZLLKMCYE5iQ8qnRvodxV/qZtlyIQNV4oS
	 DUT0QnLJQE1RH8H/CsV1uQ3JkyI/zyo4pMxPLeDyZv/rEj5DtxIVA0wlnsuhLIjOuys9+
	 /ySYK3ca4fWGZkbqF2OHyHGWo46ymFLNGPruR2uMvjMXTK4uSQONngsKw7ELG+z92fGP3
	 luPphKJtV5CbQ5jNocCpvaPXL+Afi6c9jxKP1XIk0C09z5YpQRkiAUaD8nYi0j+wSDhcy
	 faAmRrL1u0GAERtvyVUjPOXqM0gfdpxVM7F9iOW1TKQ4Mx3pQkIRCnrUmahjWgORPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116699;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
	b=Dr7o7hbfdRqIZYYA4IPnQcSflG77VZHuEDm4SicB7/xkRzBPiARqFrwa+18NBO1QBP8F
	 goRt0c1fWCq1N69iD9CzMX1tC0G2sNOPL+xn7lDflI+Yr/FfQwTDtHvRGnSe74NpareXU
	 h/F4kZoQilX279sn10YAJ/xnHW/FUUPwXG7Ii8lCkFN40JGqDFZNMZUYiw3FORfsN8WDh
	 mOhCiZjgRwCObeps6vZH/2ymx+BQP2ucBPqdpIV4QlmU9QmkHrYn5jAbqJrvr54lBbGSJ
	 tSZJou9MvXpIC1X9LUIlgtyk7JIh2oVBxfM0sBHKZOml1LGChwsUs6I7FGXD2lHPrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdYSj45A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn210D0T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6888F606A689
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6888F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdYSj45A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn210D0T
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mhiP469118
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:18:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hCdkHLdsV+c
	maaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=; b=QdYSj45A5IOvKX29zP0Rc0VWuH+
	qTjJDduZwq9Cc52/GcC0yW7Ij6JPO4uexnBpRyI0mRCeSH6jOZM+ndJ25JrtvO3H
	UFaWW4C3ID9brF8NH9Tc1f9hysDVqb1Ssqx4BkILTM0/4yUoC5IyE4hTrc6EguCH
	nVOvO/rDchHkb3qVPxk+2s/iWmEadYZXOTQqSm7yOKb3HNudfkFIYPS+vxYapbQf
	T1ChMunXR1WUXIlmpC1l+mlnD8DSkfqEKrj+3QcWnt4OnFUOeiL2BAGg0REpVqUo
	PJssLYKhVUKbRzVKRoesJgwNak5dey508MU7cxgI4pTfwhER5dMLv/FcH7Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20m1j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:18:17 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a064f294cbso9024520b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116696; x=1796721496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
        b=Zn210D0TkEWjYH39zeeYws27TpoKHwsitblksGKt3595DeE6V5gh3DTdl5dD5ooYlA
         o2lVYgfQGxIBIFImyU9w6ICULlSGIP3FAKeBX0bRWshyvCmRKqpe+xigilU2+NaKZYHo
         QMEgJovh915ajtynETaDd4Xig5TfgfDZBcz62yk6U1menalIurwMY0REr70TQEqVk3po
         3k/KV6frttuXY+BBOmDheS6I0zeV9x/o2g8BKrC8GU4A8HkGzzsIX7SexjSp0w3uz/JB
         H3cqHkX5cwlUWKRg5tqdpgh26xZ3MomgFKNekh99ikH72eM5NvEUPlm5AwWXPMjqSMBB
         YzDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116696; x=1796721496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
        b=UdpxAUFpiOORF3XOlhFzXTcS9yquLL1VA4F346XpMhNoN/2XD/UckIbXiTM0ouUK/c
         5M+03IC6R2VQh10AcnU6gJHqpHUHqduv0n78m3smH9Gbw62q0TW1lI7MJCF4soHbL8PR
         kbf21fbvoD6HjWz3QKnmo9MgjpVyX95BYC4/BnRLG0/bQ/UnQil0yjInWFhIQzkZGgBR
         6u7SkzLg0OvfZKVaymEiC8mY20VJCmUlYxuWpLUEHVus2HrlS03e2wtaIeE/4wI2wqf6
         nAUjySV6elAAC9BsUSp577f/+4W/G8iqSGCeL3h86x3981rM3F7OV5dAQTw3D9GNnGMF
         /CPA==
X-Forwarded-Encrypted: i=1; AL+hErFVHhjS8S2dSsIKwRbq4fQgjZ7ZCuiBJxmo3gK8tmvYjkOCdll27iZVQg5wKPuwRdQS9kx0mzP6HBAwamVg@vger.kernel.org
X-Gm-Message-State: APuU4Z+fNzMyce710rkAFJE+mVgmWFrm0PkmhI+cRD3e1HX8uiXF9YAV
	RRtDFkuo1OfGBHIgOFs657OFZBgZAlN5RJb7GVJkNO2lC/l/zveCaCHvlJsJkv6kq18LyM523Zi
	fAcTq+hKOrhwWwQVRFwTD5lNYLu3NFD1Eips8OxpP2BMaR+DifiQDFVi6jv68AxgHZ4yH
X-Gm-Gg: AZFdTZeXi4i5KevdzukTb1wcDDqd1K3wkFga10zxbgt96p92uUSEeThgfhugAzB+47P
	J7jtrYlldksw9gTyxDSbvHEYS6GozADKF5EvB09+hUtlPG+bP/aPjbHx1ZwnoaA1sFJeZjMwBS1
	o+UYsiBkLX6BxMt7MGjYlgmzUTfsFU7u6VBvgPAqrHj1oizstsCxo3YXph3ZoIZT0C3krsZeJ5U
	kW3kXcJX3fRmy6XGuLgqljDVPY+vJ4PlJ0OHGBVOvyCOiFKXyWgn3zBloguFZY8xajjM54d71WZ
	0x8L2iN53shlzwuMbCzb1J+h4WPf3LxdGVBYZsjLUfCVgE+57IoFwF1VT8reZmoil8/vZGfzOXa
	Zz03RdHb3bV+Gp4nA7VU2G+0Mj+RNskoFsPHjeCMWYar/iPP+Evkl0mMna6YueUm0GFGFTisxhu
	s/K/fBhQlt0RbxkjDkVx0gh+sd3HOlpDQA
X-Received: by 2002:a05:6a00:610f:b0:886:a737:e0fe with SMTP id d2e1a72fcca58-8cd9fe59529mr20706855b3a.23.1796116696256;
        Tue, 01 Dec 2026 01:18:16 -0800 (PST)
X-Received: by 2002:a05:6a00:610f:b0:886:a737:e0fe with SMTP id d2e1a72fcca58-8cd9fe59529mr20706817b3a.23.1796116695644;
        Tue, 01 Dec 2026 01:18:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:15 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:26 +0800
Message-ID: <20261201091727.415871-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e90d9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=zgm1Kg8FUmBngLn9JoIA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: G-Ly3afK2qGvlOlockc0_L3hkGZj4Yk8
X-Proofpoint-ORIG-GUID: G-Ly3afK2qGvlOlockc0_L3hkGZj4Yk8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX4lAaLXv0ed04
 QwZvO5KQQN2KzEBr/Aiw6gt7dnXTInLmSRNfaWDo8xOEjQX+4kGQNqC2e38OE4ZaTBpPze/Yp2B
 xAjCZHJuORboc2YDrHalkWnGM/s8ELU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX8gQPD9bYvUEt
 VW+OZKMUnjBSWkBHklTF34yT1GlGO5ManFQqJdyAzBwTPzzIby0xeA0j/DFgaBFw7pjejc60vHP
 RNJ1l1ttWpCsCOsxN9yaRl9gf3g0O9+CFXm4g+FQGrs/0yj9YSK69FpTp8aqcA7Y4DLIpEe7zyV
 0Pzu2NoFt78TRoeeVlvNzKUQ7t9lBAJwocvK/NW/2pPgBvseqjDJ++4bTr3QZ6S4iX7JNjsGtxo
 Luyb5IYqCXNHh/9Ld1Uyeho5qqhwT6l28/0e8d8etnbHUqakyvk2bPNq3d3eV4mD1z0ovDP2EL1
 vtbD8mSZwwS+BMdalEen3k24GJmG4IW19SxhDy1VcsGV8cQ/4W50m3G7pb5W7iG5XSzuhIqt2c1
 VKhRcHsDG/iNBZgP4b9pndlET37V4iHowNdtFtiJ38JZr7cq3zk7sMiokPT3A7sjWM9PhMJDdRa
 cEJr+NkO89o2vKxMyJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 827d3ba3a238..06bb9e7c2c57 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -564,6 +564,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

