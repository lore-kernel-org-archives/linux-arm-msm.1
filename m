Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313948;
	b=lTYWyCmVybR5rtX8ib2WfTFxw8xk/kVReCFkDIdZYmzGyeY7eZHN1jguHFCDxA97BLg+
	 dyWDz2+vsjqq3U9pGuhoc5qQYsGrMXnrq5IwHuOSQ/b/aIyfin+dfpFRVs/8J5RuZFtmK
	 /Vz21o0ruBXkAkGZtcsO/FI/XQX8gGby2jRQ5ZLLwHRjRNaTTNnv7HVAWS2ssonviqOgn
	 e7ffcyZV/P06rGw22MhZaddv+IzUziWw4W3kj9mzMyfG/ZY0OfQP8W4Ocit5peRHZ5pjK
	 LEefqsiwJ6ih3TZaprsjCxBvPK+cZDap4dsrrmMeBMD0JyKxzpadHJQmhlBlYxB9J0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
	b=cOsLj1wIGN2z0AmE0R/IP7klk44LR4XDAMZcykdAAt0sZRDksV8JDOkKI3z5kq7y9J22
	 nYfBuG7y6U3D2cxHXcHLWaMdyO/0mKkGGWIpr23DmZ70QbMr8ZaY/zkz7uXK3V5bmlWi6
	 nSc+5ILcXJp+5Nz9Ed+65AM+28LnHATCIxWEEroMrELm2m0eIK7yrRBxxTdmK66YP3hUt
	 Bj1Vf/r/FgEXyZMYgnIxPvaNcjFTh4ZXXcjkqSPb0retMvYyJq668tR9UfyqLUiNvZKj8
	 3kbc6OYVwRAcPC6haeFN5pFKnxOpYrN/EfquI7U4y3t6GoMQipt3NBS8th83yNaXFhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W83RLG/I";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pop9Sc2I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2190606A321
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2190606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W83RLG/I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pop9Sc2I
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGu9m62541850
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=; b=W83RLG/IAn62Ualu
	QKmj4Rr2MDu/+k0hHFuwVs2kUCLRI/XC4UCi5kah1dZEBiR7ht3X/wMAKoNSyj4w
	/mzRsHpzTiFLtKHywyE7KZ0KD6CuyNkAQDsrgQNsfqYP64A0edBmfmmW7dAHZ1uH
	vzGL9K02CerKgFnCMzLL9mpMJTSG9Au6u1XrB2HHXOtwcoQyncU/0X/5epfHWwR3
	Pp+oxkVcUfVGQPU+W81zLm+LN7m7miPVBb2Jjgan96Zk9I747nv5ZwFHRKo5bc1C
	0arh8ZsU0LNcig5ow+lF5ISMcez2zm1rbEa0PyPrm5wBzoAjNzDVLlf2ZHxtPiRI
	Nks4zQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrhc3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:06 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso61001465ad.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313946; x=1798918746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=Pop9Sc2Isyp9kecK02Q8M2ocwTbXSUGawJIOegXipYXMOLiqIzqLH6Aoo5Vx+6rHDs
         MQUTiUEPERqU9S1+Nq83PnPJtDZnRtvVj4bMfTyU9HZrec1d6hT5i567GxClt1r731b2
         ICuVlLjkhzbMc7HTfdmodMRCl1rGwdEJwpgcGakqLW8whbUtFt8U1fv4ZlRPPZ8iuEUM
         Tm1suXdHe+VGtfKPLeORi/43K/QC6fpacE02vHwh5PKdnFomXDc997alHFZSa2N3CsiS
         pozHTGPD5qO1W8/716aikPzjinkMSNfKKyL5v+hSoJ5s9IWU6n2NJNHNjHrvGpC9QIzI
         OSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313946; x=1798918746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=qKQ16aJcdqWvUPkyb1MwalzgtJPTH4pMVe0PWl97r2KxyvbAlfJP5axgucdIKDVo/O
         6BcCB0k3YR18A8MtZYe1D/ycVpmpEMKPPJTjvdSF29bPSFEpc/4LVbUuZtB7C7yL8+Ve
         1VdKMVxb3W2fx/nZLAAI/oLVrX2uc3ZYEzzoEaAT9QTl1sd4iS88j9V9zlgZW0NINrj6
         dW3J02wmsjIhe6M6kc8Gkl6xCV9GAJqmYeNC4VCc7mmneu/bqm6AZJEMrK4u6IkHFu6H
         o/Fvo+G1a8eBuUkNP2qMLv5BoW1G+D8b0JoUXbjJL+aOHnx33I69nbOUzscr2BsIG2r+
         8yeA==
X-Gm-Message-State: AB4q+uHB3sV0KPhwW0chY6jTXYYavOK9lvdiUYbTBbVu9CR+YW3U88CI
	NW62qLisF9uQV2y941lbgKmu3ZjYxP6kpaNuGBaHzWzjGYazmVGtKZGkTHf40GXa4HRW3QxeMef
	tICxVz8KHVyKh+aWqJi2ATFYunqrlkfD25aF8oay9Tc5QkwndNcMjm9NqX7mGak9UfVAN
X-Gm-Gg: AZFdTZfMhzz+82X8C3bN09uraPfK6uXT1WbI/WWlBAQZWnsKrYyir06rviQhtjG+4br
	t8LfMZ11U6UuUIaj+Hv1zXcS0fWY9+Zep2q5fEl6jAHR94UjmNwnqRuSg9wGkrKEeRh5f+jE396
	1UPyavPKu5sm0RpEoN8aGBX1+HwnhNO7ZwEAx1znh/A3Circr1Z0vh61coJjAVqmXhuMdUfPktD
	TxErXAteBtpSRxbYkI8jFBpvOxobQzufoZ2EcCnre8kFrQ0x5GY9k4vl5onX7dSYJ7odI07tIB5
	BtgAFRETnMJITFHS2RQ7lqEZ9GT2Ridt3RPp6xu1nBIg0zo+BSV697dIxmAPfPRIJU+qUE01/Oj
	EUZg8M3SrkyRPVbr6dxAscvkDOfoMP/JLYgH0ZbXYlaASi5YSxNXj/Gh5kZWuMhFR9D9CnCmMcl
	r8ZijdIidppxB9qvRKRmk=
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr79698745ad.36.1798313946243;
        Sat, 26 Dec 2026 11:39:06 -0800 (PST)
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr79698615ad.36.1798313945816;
        Sat, 26 Dec 2026 11:39:05 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:05 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:50 +0530
Subject: [PATCH v7 2/5] mmc: sdhci-msm: Add core_major, minor to msm_host
 structure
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
Message-Id: <20261227-sdhci_dll_presets-v7-2-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=1350;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=kafvyW0Yuh7TNPPu2tXORrR0yxm515nGGKzp/WQlmIE=;
 b=PYhgN24y48bmJG/1TMQ8dai1E9AnpSj7VnO1N6V02XNcmkari/IYqIRt38aLgOvvij2MljgjY
 dDlbJH2lDRSA80J7mdCxun/CZgxc3OfK2OeGZymm87MmuIF36pdY/D8
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b3017da cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=PK7NwhktG5IhTMEw4kUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: KQokmn7HCEKIBjTpeYF4uzSwvQbeqU1K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX1tKXX3SNEvoi
 PH27D9odp+YhUCKZMS4gstMm61L5Nc0CoiqkNXtsgmRsSzTDkpQCY0t52dlMMormCUyNC0NHRmA
 PLqPw/+4miRFQZR5I/UV2oIfLImwY5Q=
X-Proofpoint-ORIG-GUID: KQokmn7HCEKIBjTpeYF4uzSwvQbeqU1K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX8ATVWYExwlUW
 o+CC2B/HbK42Q6uZDHJCwGN6BWnmaCfeLAyT7aHOZrsTwWhL0ALVAJdSFQiHQoGYYuZ8N857qkz
 x8a+Dj113YLor2GQr2a6lB5ikFBHDzAfxefo3jysAr+Tu8F7CE45hPLWe9pi5JhQVmif9EDU33y
 OTjbS8eHRx8uM2V4VPPnha6XBSyskxFt5aUKGThqjPts6lDE8Wyu1ofWJpq9r6Z9bZxplFFHfn/
 0zmG/RMzccuLAUgjDxCBw2qtK5AjughFw9LtdHkvBfXnJHdwJcg+5NcQmXjwa9cM6SV1Qmv0ZQ+
 9WDNiKZDPhsqg0a6MToffR+8PSjzPnYCrn1fbBEVHCD9LczvMnQfq52yqv6EGoE52Sqp0WS5N0y
 UY3r3UPRHawKCaXZxVAb6e/m6SeBTXrUG2MbTKc/VHizEA2X52OC3HCPuL2Vy3Xf7MOIQX45sMs
 oIyTdpKAVB4oas7Hcgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Sachin Gupta <quic_sachgupt@quicinc.com>

Add the core_major and core_minor variables to
the msm_host structure, allowing these variables to be
accessed more easily throughout the msm_host context.
This update is necessary for an upcoming follow-up patch.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..364786d95661 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -294,6 +294,8 @@ struct sdhci_msm_host {
 	bool tuning_done;
 	bool calibration_done;
 	u8 saved_tuning_phase;
+	u8 core_major;
+	u16 core_minor;
 	bool use_cdclp533;
 	u32 curr_pwr_state;
 	u32 curr_io_level;
@@ -2811,6 +2813,10 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 	core_major = (core_version & CORE_VERSION_MAJOR_MASK) >>
 		      CORE_VERSION_MAJOR_SHIFT;
 	core_minor = core_version & CORE_VERSION_MINOR_MASK;
+
+	msm_host->core_major = core_major;
+	msm_host->core_minor = core_minor;
+
 	dev_dbg(&pdev->dev, "MCI Version: 0x%08x, major: 0x%04x, minor: 0x%02x\n",
 		core_version, core_major, core_minor);
 

-- 
2.34.1

