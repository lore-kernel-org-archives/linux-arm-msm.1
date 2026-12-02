Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199327;
	b=BBWT2QASWW53Uejdqm8xDw0XN3Imtad0CLwHI44F9qbyUMpQqnX8lBZUYHdhMdSpXOoo
	 e1kgqLMDcgRhfLId22YBoHiBpHexN6+vn+9T8vrnGjAGjrKrTJ7PdqaKh2hjcH9OVT2i2
	 pZJm4iA1l0UiTYjw5c0kqv5Pia9dwOissG2kGLcc+ZHRp53s35VCW4gUhPMWqC5wD+XWm
	 8TUG8KQHBNcZ5TZaF5EhDcWzItKADd04BDokQf3iPGXqzdFc1h1YwDTSg1DVVdCQ6Duei
	 a0GvAY+bKWWF9Za8gbi44wRSdLc4cljMUSe9eGeqjhSFw/dy3f+IopWHSSn5apsUm4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
	b=40HYh7XNh4vWSwENXJyhwZXH/7H6I9u3wkxcsm4dIGVql3aVkdgrryPyb/A8Qd1BQ5EL
	 RhuBkHPe1kTafAlixc2qlpnQ8BbXd9itNxQf0WrL4kGH8u2Up+uZb0DCKNSR3r9U28Qj8
	 pPnrxx2l915wDTqKYFGvnPCKtTz6Wl+sinswf7XH8W9BmfUgSDR1KyypiwiJ1vQMTBqKI
	 7dFm+mcNwsqfYRyV/3YyxTuSPDdMlNh+qfmpyvmp48gFwCzYIOjR2WuId0Dc0v/0yAKyj
	 WMVMjRtpxlxf0o9LXxCfHL/IPjVPyCyW/wihtjil9HkJBYGil9iS1/dalTgTYjTTEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2HeUgRf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B964C606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 08:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B964C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2HeUgRf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pTEh4111442
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 08:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=; b=hcFkiVbZfVnowVh/
	YyWqW3Kskwi7H/Sbqea6bev4lWNIeDNmNcz6YivPcQmsrJEiDIcrRK/pEnyQX9Un
	IRSSrf1rqjOd6aWZMyltL4+JU301Yfz6bbycFGCUys2nk/KvUHQNE9ufokNHVfA4
	Z9tNp/kI1L9zjnAEzF0W6d6ggFxz79MzgZK4POVUv/w0H5elVKAW91/ak525EKjX
	eTTXfDwvpf0untYVoMuU4v44Sf6GDR6ZJB6kd7Vq1evDXs1wstSU/NInJGiKmOw5
	EA7sXC6VQSvO1nIQR2DlsvNVXYxs5BkiUqVGgSnw+SDd8pJWnPDfBJ7vB9zrcfRP
	Ponkyg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vk8h0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:15:26 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3846d5f54c1so13983235eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 00:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199326; x=1796804126; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=I2HeUgRfIWUP1hGknZl2Mafq1L0xUbgcCJzheFDwuHLCKKGa8hEdDD47GT6Jaz/tHo
         8T+hI+941Gx89Zhw27VyV4iE1qrSDySe8xiu0QAYHYln2XNpUsVdl/Wfd5x6CiI04cCY
         7DH7akMd5QuSKIafPlDDymnOPvoOhbQiME/oF1i2tQywQuEWShHs/hXcXRZ9W1kISy3T
         ApJYzUGNS7at58RfoIwCoeGsaD+P90qjihnhKAmaJG0pKu8CFUfBtgI68q/5q15ovuvs
         cAHzCpBmGHWwYyX4Pkxso4t569Wj1xiEld+nXbKTIrdmz3E4Ib7M+2DedLMgKHvHft/N
         BvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199326; x=1796804126;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=ETXMiHMn3xKg5dpY8GNMjZIzyBvynODZE32HLMcUUzMpMr4n3UIpCjhiuntiF4AbOn
         Iek8ldlvJv5tenEIHNXmI4/abNZhupjEQF+VHEZTO9UZ+Fwq6J596mDNUfnU7nuP9JC6
         BwvAIk2jhuTb9KOSnSCZcj28nrY8y7HkQcwOdpVi+LX/DAJ2arq7ZE7XgiNeQQelIMiF
         FnXBM5IPkI0zbqOC+ibocWYiUJloUoM4VNNE82I54+hkBTB9R4Q2tQpCfGj6AmfoA5Lu
         psOL1PyphgCjHyTTLK1csr4w+G41C2WRxgN5ynJbbfCS/MKPMki+AdyxKE6h5mmzcB/u
         Ug6Q==
X-Forwarded-Encrypted: i=1; AL+hErG1OF2qWyl4gTHIogbY9aFCcGFBR+ExHMASOjl3sqcp1drm9R7ovqmUmJGwbrnmdgcCVpmf7cWQkvVK3ZNu@vger.kernel.org
X-Gm-Message-State: APuU4Z+KvRfTMw/oMc6tJ4pmyH+4aWQ9uu2UW0/JLqBKPkXQQJeWe2EE
	j1Z77QnIbGm6Ds9fizj8Z8DlOoiUG7eJTWmB1jESKpxBh1u5JNVKm3VlC1NEyciXu3Pe6WfKfLx
	m0wKeCR9MlnYFtBRQODtpF/euyfQdDNO4GlEEqUIICfv3X8NFubIDkUZ0PM69BlxGKSwG
X-Gm-Gg: AZFdTZcYyGVzfC8Q3SnaQ+7pQxrsBn37jE6yZiFUUSOSqDm+16lZwPmuJ1KlrLTr9kV
	qFeG0gkt3LdY2wY2YWoNj0O7LyipBQNn7mi5MoCotP5GMxULGIXuQINEpzgMUTCRILokc4JVdis
	waqGdmyNwL4GvFIOwhZ8YL/HRs55D0l7mHZP75PUrfE8vNuRmHazF+cAo26cSGVlHiSqb1iLSPF
	DP8tqJYhc3Y6Sh5NzzkbHFcjy6xtWqiRVtfh91F6U3cb0mCxSw2B47ViKjuwg7W81A2U4UcNqtp
	nThaknjX4rvi6E6OjAEBtzo31t4C4Y3urL85Vy4Ma2QFUyLspdS+XzN7VY9fNmIDxajuwxLeusz
	QTcBgvjwd4s2Ssix/iZF3To3rTzxDBqMt136DSukI6VkMSOZnFU2qLGyWcJjzKAYVeFne2UiS0z
	Kr9kJW+icNnQ==
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449048c88.25.1796199325238;
        Wed, 02 Dec 2026 00:15:25 -0800 (PST)
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449026c88.25.1796199324663;
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:45:00 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom: talos: Add opp-level for UFS gear
 speed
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-3-e2fe4cbce19d@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX7i+fxvlQdtNC
 emSmpykNFCCMZQ7L/w/N6+y8N+H12zGirUKK/E2XMpsp1yyXtSLl7N45Aol14XgbgCK6nNx/fHE
 O7G/RVQYOvNRfl+0GT/ENbPGplMJLOybNtMOO6Dbv7YmyKK4SHYM0T35BRsaZq0EpGxNxazFSEy
 UFGb3oGuLPL7ykUBrwRMz5qZiTi8fp33zI4yNiWq0ynLriX6+/dCHMEbIRwyhFfd03QClTSTaUD
 ZRCHVBQbbtr83lYT/+hPx0MAPyHEV65IScMWQ9JxejsNf8DrSuEGSbjUT+8cylntEGxu911f7gH
 kRVLBhZb82VuefyQnsccDIayLAOk/pzfw8nknmqgKht26UwCmxV4sGtWIURxQB54JP0cc6Kwqsi
 5LTV3BNERk2asjByGp0t31QKgKDG+Mrkl7+NDo1Q7xmKnPzIBzloyboZM3BitstMoYkLiXuFz2e
 l96yGfh+WTSWCyaMOpQ==
X-Proofpoint-ORIG-GUID: I9XTGcODskgeC6KNdd15C6ZPdazXVRX1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX3MIJwuXJXjgt
 jjf3Y7gDFLL0htVpLhE8SjEeBoX1ZH0WCDa+qX/Ul5cjq/IxDtZEoYAEh4NTemCzakEKDfttVoY
 V8l4DvNCUiJS4k7Lky/p4WiqAAaszUY=
X-Proofpoint-GUID: I9XTGcODskgeC6KNdd15C6ZPdazXVRX1
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fd39e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 50MHz, G1 at 100MHz, G3 at 200MHz).

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..b9e21108637d 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1498,6 +1498,7 @@ opp-50000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <75000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -1510,6 +1511,7 @@ opp-100000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <150000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -1522,6 +1524,7 @@ opp-200000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <300000000>;
+					opp-level = <3>;
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

