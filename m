Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004623;
	b=JudfYU3m0Gk8NnY8fEFOHA0eXtvgLY8uiF2EAOfZJpS9faU5oz9VJnTKx2Po8NcggDdE
	 03BzO6CajW9kmOIJiS9BvIUo9iNfANjmkn2GR/ulcTETLTt2b0vv0+XmYD8Uet/Y6JkjG
	 5OOXpHwYkXI8X+OyaUW0/BiN0F59AYM1QBt7/IEZDChrGcoIHTWYP64Vd1ctjR8jlW9B4
	 8j1H8gtPsQDJH7SjBQcGAV/vMfijTE5tEGEotDYwYJw6+kYFIdViw7CWMhUcAsGBBF4gt
	 X05fUiyPmWeF1id77ObAKjQfKAcA4TPZ85Ni1r8uOrxpXgVTFzH6ZHdmlUePCs5BUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=;
	b=fx/net9z+e1U4Lxg81/M17JcxNXujgm33mtFyUSLloRuG7OqH9otE6peiNKrJlfTea+5
	 PyhnkejbPXQjCMsnjOrgJ4ycPByxjYqSo/HaAqcjSipcy/0UGBsfVtXqNQYebpt724wBe
	 xA0Buvh4RWnyb4jC7vueb+5ZJv69EXrrZdzBMzW0x+XeeUA+uDBNQV+zv4dj6MCkoH19n
	 4FfXXzzQN+QjDM22sfydFN40xYuYUnSx65bOrkuL6q/ABt42Ku02wOmnSwRecMoQ8i6gT
	 ydL00podG3dLEMJtb8xKUFOo1RAw3UrnbPjZEfqnr+AsYFBA51ch3wDP6bpMheagvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="j0/5xmCA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HxYlBCLA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD5D606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD5D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0/5xmCA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HxYlBCLA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41NpP1584941
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=; b=j0/5xmCARMJnSGKL
	+6egYxq44aWi7ehBD5SJ1oQoKMJ0U/2+p9vNDDRBwqV/+EtlA9I0RKmT/EVBs77w
	LKFg25ckjJr+3Ku7ZdDBklsGzEv2Z9bx+en7HT86DDYRHQ+uaJNS9a7ARbOaWwEO
	Y4wpD9lPaxFOl+Y8+m7afYbk/cct1mCYlnNoRr7S154sZO/P0ey0/vUbxyZnlgoh
	bBNBM+qYGxETBsMUqu3Zb90D420rqtMis5CSgWbBAR6DueOeWOXCDoDWfElgA3Ff
	7SbhCCMOZIhpV9zA4CaZHlBrDAM/HAnAj9b7on1+PvGj24Geiytyc0H0gCEET4z8
	TH2H6g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwaca7rg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:42 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa7b42477so2426551eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004621; x=1798609421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=;
        b=HxYlBCLAex+wlCCU8CGNdNA0IkPAlbCetwQWrKrnXIwqa2F8lNAOEz8NEqfnLyWnet
         qWxLCAc6LnUlKxw4WvXNpiQf5Bw8FIXzYXWGoKxZtg8xfocGftNoMJEfBhMtE8kcKZC/
         ZM4lut1LBlXmhhOAxqW0EN50uPNevEJ/T9iwIh0qU1TnlCAg7+hWR6mAlXlmsnX1qA6O
         xB8XFn5uboeVUUJspB8gD2vCFc19H6nzn4eHopR2WW+jPfSTaL1xiUXtjh+C9U0DQltT
         IdCYX6m8W8Lv87OrXSW1SoCS8zyWLMZjfd9JRUL5xDIdFRJEqJ4A05EiN4yxUwBvtJCy
         HILQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004621; x=1798609421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdXtiY9Tn0h0a4w44TfAo9KiQuxtUOdi4b0g8EajB6Y=;
        b=Cjm2E9RCu/bFdnV7CF8klME4sDK4782pTytI60ES/QbhLRctCoZKL884g1x/ApsFK+
         i2Nu5tSSCWFBjcZaiDEte5VaDejKWFvDdwwImjvog/uUes18TrJ7IycNlmAZtOz8HSC1
         6nsxCozana5mwoIXXqtgeoOD+zaaqkrG8w53v2cbhvP5I9uJ9XGmsLYEZzf6dTqTbQ94
         yt3zBtW8zSLpdNteG0gQxiTwV2PMiv2v2113rhRsQmkGl2JUcYqT4TzjxgC7q8u0ksRG
         YwoL+sJOHjKDX79vDupRZoBQ6jqQgH2TR+gXdxzfUfwSrFDvnjH5vrmOquZr7sv2k7OC
         V2mw==
X-Gm-Message-State: AB4q+uF3XXhsZLKko8+uVmMsJrpl0jSe3i8Vzjz8+R/WV+MOI8zSc89c
	/+GN9TLQ0sBfgsN6yCLiV6btTs2BZRUPvnbZ4PJlmaZ7Q4gXez8cM4QWRT3XwkS3OwOYhnTIhpq
	ZB/1N4V5ii+fIboAGgtnG1kFp85roHgxX/n8+qqydi6Fm9zNR6zrVK3pBestR5t53w/C2
X-Gm-Gg: AZFdTZc/SwlXNdzsMZb4YSeIjTZVBHxJKb4Fgu8qlMXz0OHxH7wrjY68H3GrPFKA42Z
	QsuXCOXb0Da7G1oOs2SXHICQ3UMQHC84plb2OpCNWDDNtZsUckpVTvJcnLYxVhFGNRuk6wbOcWQ
	S7mq6XLgMbqZyu2OY1gz7GWOuubaPAiiwHbNDbSZD0h92Hni1PmBL+4Q5/zR50l3UL03ANJ1NDX
	seld6zIPAYvUyyOzcg1cxh6/YEJOHVqTDU6kgUfpqPUme/gfzaT+WVN8hf9ykGeDRopjS2MRTQR
	vWaNTmhj2jcOMxRkcYdyCzMdKqZI1oIMXvceikiNh6zFA5+rUUwPgcIiftMT/kNHmgWw7hdSrUK
	0p4JjY9o+wVXCHdo1ao0pfkxpI+56/xlEuspmzOUI0lrrSa/3xCK2mrZ6aBAN1K/SCg2cBlKCtH
	l045/Hetf2+VXIYZIvL34=
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id 5a478bee46e88-38d0d545f4bmr1351382eec.21.1798004621467;
        Tue, 22 Dec 2026 21:43:41 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id 5a478bee46e88-38d0d545f4bmr1351356eec.21.1798004620923;
        Tue, 22 Dec 2026 21:43:40 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:40 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:57 +0530
Subject: [PATCH 12/22] arm64: dts: qcom: monaco: Use the lowest valid RPMh
 votes for PCIe speeds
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
Message-Id: <20261223-qcom_pcie_opp-v1-12-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1833;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=s30IEOqckaE5UjozXF4URA7fSPFNWa8u7WNxZkiRnIY=;
 b=zxXJ5r/6Yy7u8UCiMMQVnBzR6on+HkbjaabKE+r+zaJcogX7taMvR3G+h3NLltLsSRduP4ChI
 z0w7mw8YavOB618ntzNCRckHJtKnhfPJPbu0dFzFLL1501fFez7OdJU
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: tBRDlbDA_OBXAhI9C9aLRfs2GBv0gOTY
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b5f8e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXwmywZZyVZP8q
 Rx8P6RNRW2EnnDYWHBAHUqtBjWOiyUF4k8Sur4kMmh34rdvc91oAEYkhwLD9iUoqcOMd8I1hPAL
 r7nNpDJZWXydfgKd4Y71TLkEZcwbsX9tQaskwbjNfO/ItiKigUNgl+QiLAIV5quAWXANv9j6Orh
 xKkII1vuDQilTM/BKaRBd0CNoAQqTU1HasrrUy16/WINpyG0w6giaj3HR/3jNCFQFuZh4A9Nom4
 JIZRUaazgoBomRSotqAYdY9jNnvlXY3HNQ54lQ8YtwRbDTOc+hBviS+AMqRm4xYA0lS3kaOLg7Y
 Za4JvDWEzxj/bLkrjgn1hjuzJq45AQWMvw6H5zDUdB09wMPv7lIsXrCFq9f/aaqDDfKItvl4/jl
 KfRALQq9CHoN8jjiov7JyFYF+JwZhLDyC4xLbqDl5XPO9RfKligjQ0ztxHt6JaKj0Jj7JsgQ3W1
 mLMoaFCEQsNpPA2zalA==
X-Proofpoint-ORIG-GUID: tBRDlbDA_OBXAhI9C9aLRfs2GBv0gOTY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXxM7aJAeVCqOn
 CeUhzAcBVWyrzU0C4JgPBEfnvu2ig2MOAGlaUWvGtr0XMer1cVOQXsWwLWMRAyiP/p8Fy1yHAaz
 kFWwVZ5E89/QFPLnyH5cp4/6vlkIdNk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

The 8.0 GT/s x2 and x4 entries voted NOM, and the 5.0 GT/s x4 entry of
PCIe1 voted LOW_SVS, which is below the lowest state defined for PCIe on
Monaco.

Speeds up to 8.0 GT/s are supported from SVS_L1 and only 16.0 GT/s needs
NOM, so vote SVS_L1 for those and NOM for 16.0 GT/s.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 917de20a5793..f098c41d12dd 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2393,7 +2393,7 @@ opp-8000000-3 {
 				/* 8.0 GT/s x2 */
 				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
-					required-opps = <&rpmhpd_opp_nom>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1969000 1>;
 					opp-level = <3>;
 				};
@@ -2593,7 +2593,7 @@ opp-10000000-2 {
 				/* 5.0 GT/s x4 */
 				opp-20000000-2 {
 					opp-hz = /bits/ 64 <20000000>;
-					required-opps = <&rpmhpd_opp_low_svs>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <2000000 1>;
 					opp-level = <2>;
 				};
@@ -2609,7 +2609,7 @@ opp-8000000-3 {
 				/* 8.0 GT/s x2 */
 				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
-					required-opps = <&rpmhpd_opp_nom>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1969000 1>;
 					opp-level = <3>;
 				};
@@ -2617,7 +2617,7 @@ opp-16000000-3 {
 				/* 8.0 GT/s x4 */
 				opp-32000000-3 {
 					opp-hz = /bits/ 64 <32000000>;
-					required-opps = <&rpmhpd_opp_nom>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <3938000 1>;
 					opp-level = <3>;
 				};

-- 
2.34.1

