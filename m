Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405860;
	b=0VnCqCNXNcOku/ymr27KmtTxprCrpObiYSH5FFCjL39WjppfIpaPnlxg8xNt19/X/2PS
	 ARiwiXuzoeX0dcKiLtLd3bXvVCvRI5Y+wybnkv7wlAcGN1TJSRhNoqLWhIU7q16mlOmzL
	 G8YBmrT4Bk6Sri13u7nhBYulWMViG9SJsZVYPQXscuylhMDLszaN5UrAFwiLoWKn7lt7P
	 /EoltdZu8x6pq2TO3rv43wlUrnhDehxkuAHeITG1echKvTk5sLXkUN6LXM4ICKuzNODnZ
	 43eaoJYUC6Hf0NJUkeivQSY+OfsAYUMFup2cN3TGl6hvlpj6zMaCeCvS/wxr+/I607Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
	b=18CgBncZEo3DBgU+T2D4gl6kjcTvxdjlbd55piLz+LmHH6m2uYZvLSusR8EhqiGEGSSe
	 D0ZlFPTAaIFgtjCbIQWlB3Zr2VzfHN3IagEOhlMjqAjSRhEU3WXhb473Wm78TwvoXYr2b
	 r+u/QuFoWltexGlr+ykazAXihJp7Fze/RBTUjO27MZySgjjv9NzjfxSHWQDErD1ODw4EU
	 bIb+fW1hnepI/WFvcaK4QOKY7j+FgA6qZn8Nwjl6Z5PQxMji9OfTv6xIZwsJzY5LcpFB9
	 3qibETOlGZiGZOxFQc1B+IMSQueDx+ftWue+ru+vfufdiSfcVtdO35+v2rh0TWd9iGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4ymvPgv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsceR0Lo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CCF606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4ymvPgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsceR0Lo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK12jK3058446
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ieXNGnyNszck9ADIFRbvSDXf
	FbtgA3pdpo9ruj7bm3g=; b=Y4ymvPgvwngZqugXUfi+DWZZRl6lRHv8JgPGVAxv
	MAU2YfrB4d/rhBmXI0fk9DeLMpsrDTDENvA1TPdU54OaULv72/B822ztSiWNIxX5
	5CKCL4+fCnmYeubEuXNu8cL9TFkqrA+XSo+szhgflVcDetBG9ISOVk91iVyLva+3
	me33OokXEns1Y3tYjXadJmloNK0Y+QeQqzXfzM+to2arQjuqMA0shu8/eqkzsqhU
	UtnPEFSfkzCH3g+e849wxHqgNk2n/tK8qM6i8FacJRPGXYm0lV8isdqTBkUdSXua
	mAmj6hfIqcgECJm4IbATQt+jozObWR3bcYcRgJTGMxkQrg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns34qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:10:58 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92499e7d218so82957626d6.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 13:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405857; x=1799010657; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
        b=LsceR0Lo5C0xL49iSeOheJWv7XyRIIqwcqW8DhrMMwoXGarWFlM9hccBWi0D2Zvabq
         qT4d+5n5G4VzCuTCYkrkX7voAJaHc/8P4/cNhaW3UUVoLQRiEaCP8p3LXs2oRr7BfCFu
         IPmlJsdSjV2qQz6Mka8Mk7OTO1yybO/VDwSxoPUBdaWjTrrmbq/BwCCFSfF5A9jfw0oC
         lUgmGsBK9rSaQfJgw6d/HolozhC4+nPYQWQsfHVFvorQjf2SO4uD4SNgGM20EsTzpmfl
         Q23zmpl8xVqc/wH/F10qBTsJrE0TG+BhZpxFhjGrNKuF7h5KuycZVp82OBed3KdockUw
         KxMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405857; x=1799010657;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
        b=Smn181luH/U6M9xa9IdZhOfimH7/vXtU5BI3QaMnxdztENLRA5NWd2SzKDtznf49al
         fXuWi1poDGAnCmDVXjBSLeT96sSnrWKpkVvJ+I1ZTUq0X0gWHRpj+c+bEZ4DhDBmHJAA
         bYxCuUKZdj9pffG5+vuaTaITryie+a5aDmrQqOpMas65fnREjTtthLi1E3BDAFWg0SIz
         ZxELOnkAn3f9VWrGtXqPm2ZYkDp2boQCqBcjBDwe9cHkUqXjWcFO1uDiYXRL69gI3RS9
         irfd/37k9g233guh0NiMnmieiWxWmU/yjaJ5CdJITuXYuhb2VT61tQhexWAxKRUGA5bp
         QadQ==
X-Forwarded-Encrypted: i=1; AL+hErG1BK25vnu+K+ra5+0oKgf4C1s/+EtRWaUALcIcnGimW9dWiTCm3y+8zhFKXEaszIyQXRe7OKbKy2rQWDk0@vger.kernel.org
X-Gm-Message-State: AB4q+uHhLwmPnEtGcoLOuhZa62WDvtPbVmFbOIzOebCDr0MdfprUGZ6P
	RNmyiFIA25FDWqPotDVj0FqaG4iN/bJfRqHka3CymmDHIdZjg+WOsYyWabakamJeP5FGiwHXa70
	p/ZAKbL6cyOKbPVg2xrDPYGnJNHymvu58pTtiNl70onSB2Wi2XGhek08/rFHZ8HuhcgYNfcEw9k
	GQVX4=
X-Gm-Gg: AZFdTZdyoepsiL4pZ3jPfv6xi2ZXQw7NpLQwTFU20sHfpGVgOx075S7BrtPu7smcdBB
	ddE/Zg8qCsexQ9bNDvf29/X2nVNxBswMS8V8VflPUrW+TW2Cw4UB+Q3f3s4HxXCBtpMPKF04Wz6
	qqjTPMqNA5VdJf+Nj2/JJzM5YfKoS332aGjkoG4wfZHKEyM1hS48Sqz4CTPL8INyzklHzk8bJzB
	TPvqWX9o1uQG7fk1ter3htXDlwhONRThsEt+Pa41DgrWhJEi5NNGY7GbbTdxoC/O1Qgzmrm6v26
	fZgstnZZAV2DaLzFMEI52TEby5yYPZ4/xK5ZqdSOUFuGr8b4TXNnNAz3EaK6HSryl8xndYY5XRL
	aCaXBs1sEalqG7j7sxvsovNCgqyDTkW1K6C/LFQCWpLLtWKOdpp/JKh0TLGzxoVHiKQq8Ogohym
	/3IE7XMUjeusfB2nEEuh1mi+IUYnSMLBMBljJ4TBly+4w2wvP6TomIQr+nDyGxhT0BxbUo0Fuf
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr348481906d6.31.1798405857560;
        Sun, 27 Dec 2026 13:10:57 -0800 (PST)
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr348481406d6.31.1798405856996;
        Sun, 27 Dec 2026 13:10:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a4absm4869355e87.50.2026.12.27.13.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:10:55 -0800 (PST)
Date: Sun, 27 Dec 2026 23:10:53 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep the PCI0 BCM alive
Message-ID: <vir3dubtow26paleqh4k54zxjcuadv4e6sd5zqs7rhdpye4tab@lhv7laumnf6y>
References: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
 <764927FE16AEC66F+56b855f6-2180-42ae-a469-06e8f87f1f6d@radxa.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <764927FE16AEC66F+56b855f6-2180-42ae-a469-06e8f87f1f6d@radxa.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX99V+74Yx6a07
 Y+wB43qLGHQD8b3sEMd01UFWtGMlqZgp6WSZpU6OQaLDt+fPlFFrtt2KQHNMC2sVm++QRhQM1TZ
 E3MV2xxu12RJCdASNfPM617jsC7X7HE=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b317ee2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=si3SlpV4wafkLxlEM7gA:9 a=CjuIK1q_8ugA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: H6POqVsneWA6_41xgolLw-IwCC7yETEO
X-Proofpoint-ORIG-GUID: H6POqVsneWA6_41xgolLw-IwCC7yETEO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX5d+1/TuxHCGR
 Mmkh8WEWIQ4BtFO3SKHnt76VOXJzP8tQSdsJf1+TgfXPzm74miK9Skar/q3UqG5Xc2De4Ib0WAG
 xjGMtcG6EK0tdRKTqRiK+/jVX7Zg9myY4s9C0fHmBXXcNkYQdNcgWP4LY4LbfGiL3FOGyAbcL70
 pN/PItxhMkBw2qmbBFTls3sS39QnIxxyKGnVI0g8XzW90PFaGVp1xOnKsjGoscSln9IgVnwvlVn
 wq1UFLUuXXsUWfoGJf+zv870qsANLcPP/TKg/3ckWR3HdN7ZAcK61F4/Hr0nH6BOD/akiqB5mFS
 KJfyEgD/nj49lLoQKOi5NIZgL2e8KkN+JzybxlRFw7fow3PmZsMLpKBkPK7P25QgLju4Qv20Enp
 NCjP3SU2AM+GMgyl7qNWlcdUmIidxkDDaXSOChCM6MV9ZbuU0xq4aqIH6nAM7p6VCJn2L68O3Ce
 wtgx3NgymjXe1sp5NHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270084

On Sun, Dec 27, 2026 at 11:12:24PM +0800, Xilin Wu wrote:
> On 12/27/2026 11:53 AM, Dmitry Baryshkov wrote:
> > The Lenovo ThinkPad X13s resets when resuming from s2idle once the
> > interconnect sync_state callbacks have run. Since commit 2cc0e7454c78
> > ("PCI: qcom: Add D3cold support") the PCIe controllers drop their votes
> > when the links enter D3cold. That leaves the PCI0 BCM without any vote,
> > and the platform does not survive waking up with it off.
> > 
> > The problem stays hidden for as long as any interconnect consumer
> > remains unbound, because the interconnect core then keeps its boot-time
> > votes on all nodes. On the X13s it shows up as soon as a driver binds to
> > the video codec.
> > 
> > Mark the BCM as keepalive, which provides necessary votes and still
> > allows PCI0 to be turned off while the SoC sleeps.
> > 
> > Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> Hi Dmitry,
> 
> Thanks for looking into this! I posted a patch addressing the same resume
> issue earlier this month [1], which includes the same PCI0 keepalive change
> and also marks CN1 as keepalive. It received Tested-by tags from Jens, Eric
> and Clark on the X13s.

Excuse me, I missed your patch.

> 
> Have you found that keeping PCI0 alive alone is sufficient, without CN1?

Yes, in my tests having a vote on PCI0 was enough. But there might be a
difference since I'm using X13s with NVMe (while I guess you developed
your patch on Q8B).

> 
> [1] https://lore.kernel.org/r/20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com

-- 
With best wishes
Dmitry
