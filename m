Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858633;
	b=a9wN/AsdTChjm3hFGV26wRdO0+LNyMeLUkNKi9NQe10I1PGH8rvxwG3uOMbWDdDrUIde
	 +LCxKlq8Nn76By2anlEfz4NJCCZpeAExgmWLtW+WNCAYpDh7ZwAB7cXZtyNOro65NZHcD
	 qCK3UYa9SRjsBg7F5pCPOtNp7GsiOOW9ufC6O3rF2KtcWxu4Ur86C5jJQr1wNpzqpIbhL
	 tEHtXb52pSUNNSc1ck9fW/QnBHW8uWyzxW1538feXpeWXhiVBEJbggElQ22jLTKls37cH
	 Kg2nhskn8BEGfnNqr141CiJTkp+8aaDBMb7zYOtbfUBSj6uiBQ8Hd1atxWP5fIpYSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
	b=Haeurx8dE/1wiwHsq7iGqGa81Nakn45GOzjtw6YfzXpsvMonLv51UcT5Sza8cVYFfqUD
	 8xZO9wyZHszWkV7QvbqcOAekHmLXcxTMp2abB//SFb3jOYTWWg8f5n5leeYf4y0PwvRYs
	 D3cI6zYNKtzVOV67dN9j0fJaZ3R21VH1Z2bzaiBj/t+nlA3yuds6V9TSG0ZnNzxp6HA7/
	 232NwtgRc9hnq7C/jeLoL9LXO8AYm1fIMmZKENlFa+GKhF8Vb+xiH3ON7U3lWO5Zj4fsO
	 wk8TAv5l+O4+zKCf8j98AUWvpGvFvHMOM1jshQ+pthDGjVyjhfdQ2cedeYMuny48uFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jE/WQt5q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFc6D6lQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A42E606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A42E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jE/WQt5q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFc6D6lQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVBU04068087
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jOBqatvgVJF
	5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=; b=jE/WQt5qgtkRIQ9gbEx8YKIUcZo
	ILTsiUMmKDYUUeC6i03fhFS+3Ae1j+nKdTaoGeah6sfH/XFuU7fSwi1/HS0rSzGR
	H9KRyXxHwMIDTKYd1wE6zUromw4cpuen1UmpccGyY1jmxxGKd11HKfB0T26yCN7j
	R2U6aXDNTNsfRCgtnT0DmnGarz8huzOkGVsUz5/n0w4PFWq96bH3KAeOIKyCgWA9
	L8viqC5F0doQHjzfBQeUQs9vXEmSOmohL9WzJFLaXBP9Xl+eoz2XE/87MuDV0fTD
	prsVmLcpiNplgJCo0mb/Epj8cAz/vkQ0tUS6rlY3d9bftcOf8QNL9NmetrA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sdfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5899150eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858631; x=1798463431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=SFc6D6lQcVu1B0AjlLqgbrejNPXOgnAjk5JCfD6TkbuB2E8N9SJ/51OcjM39VpoAwv
         OFcdMsfANs2UtcToAxncBn6bBhSuzaG9jrFmGBBPnMut2CscVB8TH73x0GyeivQwrtj8
         JIb7NdIQS+pC5UppXIgJ52HezHbcjGrf6FfYwoG1Pv2gQZHflybcktGP181MyHmylvLB
         xxsalFxt9gIxFC134qZlayr6jxq9OWmJ460aIZtwytFTw0DQOp9NgE+aCbRf3BHi5ew9
         zCA3LYgyMWfOXaIbB9Sgw2x87DjpVzIEWpJCyH/IS4ihNQlc/f+KofmdqNRB9SdCbbTQ
         8Jaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858631; x=1798463431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=hpZrlC+rywYPwKpD7MAYWIQPzL+ejA8qIBrS9SPKK9H45LHv9YuRHXjSaqB4FnRI4W
         lpuC6Lt7I6zLOa1PwK5sh6EWlusjvZtfMQeOoerYUQ+HtLjeHml00aU4xcTYE310cSrk
         O8YyLJ8Iy0bypzdFKNV7Smp88YwUosmEbMX2e/iPgVxmCixsfaOI59iy1i3xZ7zcXn3+
         aZWS2fvnB8Wyxmam+GTkCd/vk3gW6gb2furJy5+68SkEBpak1ES4rPWLQTBKNDT6Dybm
         29qMKdUUcXLGpnwzk5Hlfupb921oFIGqqLWrB+gSpaZMls8SgkO1pgzcAFwqiDQOuSdv
         1P5w==
X-Forwarded-Encrypted: i=1; AL+hErFLegrxdft2X+N0SJmtsYPVO7+h0PrLnLuThXBivCQJ5XM9MpHW7TPUEAlW39nm256tH6QjI3uPOA4Gk4fI@vger.kernel.org
X-Gm-Message-State: AB4q+uEMdP6XNFdX4O604Un9i/L48PNf79qLQGeZ1F2uILU6d08ecKg6
	pdalsMppqqo1e1h/7YQaew0NvO0hsgD58i5ONDoz3pwrUnGIwaDFpY8n+LkUwWySpUo0lDBF6SM
	nMyCs2Dj6/gLx3Js4UeVx+D5kfX5CE3gkF+OLXz6M1qcFWu6XAeT5AwvwusI+OLIO5qyB
X-Gm-Gg: AZFdTZdh7tnEvJdQFBV5ufZ365YWSMmUz77w2+5vq2RamFa3FvhNjnRnm74kozqFPid
	QJ3SRTbnZu0x4OJIt+O1dQFpxtJchOxLoZV8nPtcxGhet1Buf3zwepSBrBRaz86T+ZGrzZcdGb8
	vIUXBiD76F8MXqvqooJjqBjlBvtqQbQ5XkmwpGhWo8bXbldxNgTHeoCffbcVGZpiU5+FCTKXGlR
	lgL2VRfgbhS2Cz0tdVziDd1IvmNkq4mpS+tUPVjzEgaZFDWpDYB2RNvST32dBjZ+80lUlrQIL8O
	tV8YG8YVNjEIF2LNmhO20966mq/jNGDN2sCcvtYPoqlg/mQonBhK6fDdhBmpNl8fEfoKA/2wNsY
	Tn8ISxrTg2TFYm1uKw6XeqZqdP3WP8nBA7xmNCd0JkMhRBtlFpNty4EYjfBYwSvd71eKRMwf9AK
	XZslak6czsVqmA1F2dfLCCO5PS961q488GcAbBEgsH3kI=
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr9897332eec.10.1797858630945;
        Mon, 21 Dec 2026 05:10:30 -0800 (PST)
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr9897235eec.10.1797858630222;
        Mon, 21 Dec 2026 05:10:30 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:29 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:06 +0800
Message-ID: <20261221131007.639348-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
References: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8zGBmiZAH+uG
 k2cdoXv9EwG7RvAYbtZsfkKBRhZUIQZYj5QiXVrlHaLdsFGcx3ZFP/SiOAi0v0EZOMEnPdrRq1K
 gaEVcTYOlv+JfA+hkyrtNfcHvJCspZ4=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b292548 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=szzLRETWmFZf7GmZ5yAA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: r_5p1nD6Hk1p3w6WxuLExrkC2p5oadac
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8J68DfPT+Kjp
 8nYkNlY8voA2pbIm2cbuzoWaL9Rnwduh7ho84WqKctnaxytPxSt6Kw059lnbYnzfSbE4Y0+P5Io
 r3Ibr8ZBnGCnJdlK1EZtdhC6i98yeeRS0Jxv0xu1HG8FIS8j2ToBVFafOvyV4FGYFqGU7NBgIbo
 sC7PPCqYTMxZn2r30Q6NNwjlg6Su5YdKtVQPnWz9bbBmsZDh5fAV2iOU9bQ+2fwc4UhuoM3MhsB
 3x0Fc3jMIC+825a+PFdoW/Da8E+SSnQ7hOwK9OnJWmV6pQCSxzenbFH58NU1jxrI5daycGJgUVi
 GxeF2mUK+d7Wg/tXceFH7DwG/Kc3vas1rgWTIchX4ul6JDcpM5SpyzL+ko42aMWrK31xu4g1NYG
 c4bqbQxXRNMNMZFGbhRd+O9doOTdBY7I2Pv0sErl5M5Qww3eRe8xZIuPun2mBcqc9aChCmgXmU7
 NSaMUXBxIlAdEGMlv3A==
X-Proofpoint-GUID: r_5p1nD6Hk1p3w6WxuLExrkC2p5oadac
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..0edc7adae13e 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -802,6 +802,20 @@ &remoteproc_adsp {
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

