Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614714;
	b=EFD/Nsd9n/wuilX573JsFqiUnj/CQnz8+IHu0v5QXIVU0k2zynTo7aCIycI98Rz4fEzy
	 bK58s+xMa9kiMc0ESQ65/M+7+Ee/sR75zqd0sgnX6mlYuCupxUYV02STPRxVA04QWslEa
	 7gHVOlxAXE0m6896ZaHLNvhsopH5W/Eflz8sE8C3ZhcitF1fIw6eonC1lFGBrCf57VMN2
	 5fXFtNcxnEmFsALy9qO/MnCWFUWEkf3kmXGDKZ2aTZeEe/KukCvQMG4AZ9caQOpok2fqU
	 sP++TNeAd4UMPvGrmDTzhrj8KRVRSiguM7z2SJ23Mom59Tu3kyKUODdBYt/lF2IBJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
	b=3lIahMx7yYgTk2PxlKCClFrh9EhKK1UdX+oABzsnChyfF90wpZPnzwb5VY3KhakqwtmL
	 3smtuUE62LfaL1VZApGxInL3YoiYg0VPoIxPKIQBvgZbDARG38dfqy3PWAKSrknz2LL+9
	 aUx+ldAKCNPxLXUf0o8wNI3UAjVugwTnU5FPQ9edJX3BfOh0nlWNLY/TX2dsdA7EG4dk8
	 nPd18gbp6IUvZfTr2lLq7nYCtXBUfAvXxQX+Xxcj4gSvOnLq0gsKyEbAYgyiWKw02KV08
	 w24LcoPcXuO6GOJ6vS3xCk4BfeWtNS9gIDM5qT3J0qxlR8nQr3R6jinpLb7hexx7DIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiTtlwuo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqy5oNSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB971606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 03:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB971606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiTtlwuo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqy5oNSo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73QbSe2489212
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 03:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/8KMjOgWQQn0eh3Tl71qs5K
	VhZHLAGoFDPHdiy9+EI=; b=ZiTtlwuoyqBdZLC4OMwvWwoi3ZePHzPtI+kMe51G
	O9MdK5YenA6EISbbMuRJ6M0jiasQFbglGwLey1cQ4W79fMpnCN82n4ULX0QDq8Gf
	BbZCpcfSVMEKH9EJTTjMPXNDDBkxMvKMDpJEcYy4Djeh4yVV7Z0qao4Hvdac2NSi
	6ma9+fHSYVpVypU0ucKuw4Yjidu6kEjL5CpCxUAuE32CkQ79kEgmzEX4zVvwRI/z
	GZ2FluuXXrQbZhrR+u0eCusduiT6nuVcS3EUT6Wb/YiqSfC67+DqqGvNl3OiXJws
	lluT29xtWLISN/1YR21bM2J5C+uznSg9QRlFviPkTN0Bfw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc5btv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:38:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so8511643eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 19:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796614711; x=1797219511; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=cqy5oNSoS6Fprz+CIqq1vfTBYg+KD+IJrt0F9h5ANS4RBhUBATTVfB1oW4dYjuL17L
         VVn15juJTOt1pH4Wj33hrbJ/elJdSd/7Qu2gYcAkQ0AJo4TDXItXVIe6OKoCcq6gFxBg
         ROidBUl6Yrhxn/2oqyDNhl9Oo5fdYzYLif+Yh2oAylI4mt/Hlg82PtotzluPsD6tG6bG
         7iYGQ/FipXRCG8pBXmrh5ISBHxxRSpUdKcJS00BVmYA6dcu4IC/FNs1NIieggca7p6Ks
         11tLbBGlNFvH3SAfU5WDDLBQVC8pG/Ji9VFIfjGsKGiDmvTCwrQqzsEsIv+t3MOg4xiX
         uCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614712; x=1797219512;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=yl2xIHcjUM8i77trCdVehfRvLvDfVTZZlRO9lUhnh4xmGmknerhV+6HbokIousz3/l
         MIAo+8sjUV2mR+25CiymwRvVNM/C4MPgjiyDWQqub8LBYX9ov2TDzV3U/hNs6//pFng0
         pPDFplDgVUmAmawQ75Opl1h93WbWyB2PYiRLpf/0itMEEhzjnhbzcvB2a0rUSfGRoweI
         tCiqx5u4vJUWN0S/eDglASJxgTYqBaUdeTrNJMtIDu2BMLj/zTMLzBocjlJrMclmhq97
         BJdJzvCJkvVjYdERZOMvaZVXjPl+FrnWK+78/vsKBrwR5cE2zJL91UDlURzVSUtCvtx0
         2vPg==
X-Forwarded-Encrypted: i=1; AL+hErG0pUjOKaYma162nlgqHNYbCh3lhQ9TYqOeTixL1t7P9i9g2P7yGt+pJhv3SI3GRSQUfHnIHzu37JzE4e9u@vger.kernel.org
X-Gm-Message-State: AB4q+uFVEBoID5ON5fqdwdNkXNeOKfrnxOP/DGB/pOPOt9wZ7xu/08qx
	DBpsOgNU/x34YWX6HOCswgJt9qevOp+5V69XYasLaN+ga4Q740sSdq9ehTxakADhj8VJrXS3tf6
	xWBTAV32xgrAai/0ty8wz50yu2pkED6gPXvEp3ARecjz+utCAooCfd5wNURK//5dwjJM/
X-Gm-Gg: AZFdTZchOfgvccLMCxmKPZiYHvV3VosB4ct2DzRgQS/LlckOvcU+IrcUzdLfx9Jjx78
	PnB3ZUwsEy7QvqbmBTKwOHNgist04hrQohrYMhSYTLlGhGuGXN9Cb6vaHZGMwFdN0sM5jpg1p/3
	9Lz+OkWDczPVn39D/mS1Mdd3cC1tWBWUwNtH/OsKjNzC2BtxyN0S68uckFhucgigjSOWMhrXm4k
	ObSEpgf2QgXCOqJLECb4ra4g1lDwj0ZXHLjXmN65TcDNG1kqVBhaHOlHZANDdH53XQGfeVhhmKK
	Yd47Uo/gwAW2eYv2LdeQDxVq9romKRU3ikVmeVb63Kp8mRdjhVDtGjMRzoSMhBmCeSszd4ti4rI
	GGt5Dr6t/V0KKhqIddkt8aoqNFiPJ+aNMThQmLuQ60rE7JHJyQl1DHmRoxbx/QwEV7c+Q5Y8tM2
	ANQmC7VsTypkT5CcQ0awNwug==
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399483eec.5.1796614711295;
        Sun, 06 Dec 2026 19:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399454eec.5.1796614710775;
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm40841154eec.14.2026.12.06.19.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Date: Sun, 6 Dec 2026 19:38:27 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: joonhoekim <26rote@gmail.com>, prashanth.k@oss.qualcomm.com
Cc: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, heikki.krogerus@linux.intel.com,
        abel.vesa@oss.qualcomm.com, abelvesa@kernel.org,
        wesley.cheng@oss.qualcomm.com, krishna.kurapati@oss.qualcomm.com,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        neil.armstrong@linaro.org, val@packett.cool,
        balaji.kalkonda@oss.qualcomm.com, tvlad744@gmail.com,
        effeffe99@gmail.com, yongxing.mou@oss.qualcomm.com,
        tapas.rana@oss.qualcomm.com, vkoul@kernel.org,
        jack.pham@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Message-ID: <axYqM2-CCdKJMysa@hu-petche-lv.qualcomm.com>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
 <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
 <20261203123651.1186-1-26rote@gmail.com>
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
In-Reply-To: <20261203123651.1186-1-26rote@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX02dqi3R20Lg8
 WDUVzeZtcwPHGxCOUlz3UBJMPSTexiBql2lT4+oxl7gLr8Ow83aTJ+HgetHqOzxZ7mwqYpxa5PW
 T+E3EzWMuW7IRvOZj7UcP+SpyeN7o/E=
X-Proofpoint-ORIG-GUID: VdTOw6FC_E2EPYdTc2icX1zja2VS3h6i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfXxxAyx0tW+wyp
 WNCmuWr8U4uQQYjbndgvjGJvb7mURchYLk59Kb0YwA4JOz3T1lCB3zrHbIlyqUocKByyDSxc/K2
 7DI0u4ZIlXN4JW8MneOb7Sa9mMYCm1CqfkGzh3CzPjAyaT5PeygOGG2KPXT0zviIBu9j/1ronp9
 q2ZfeyogcHLhwp4carFWfjXjXJulRE/3wQV0I+U9dcrnEyhypjbf4RePRpLgrvaksXm5HkGTgiu
 pGwyR+38kltU3LtEQlVfTQNyIHnQ1K3Au1yGK68vVVf6Vx7Mrx86iKAKPhNQKa78+hjxZ7yYV+k
 bYrtOMEekTI6PgYRNN7UVeX5ZY8LCwKNlspyzE9Ak6EPZIlva6XsZFT6eBPejJK88P+KqrIP4w4
 duebg+T75hO3IdflmfqRp21gEeLSNkLveWl9adQn0ZvbqXSSm0Ujy9Dt2KWR6+toFHASAJ70Olt
 T4TapZ+jEdadgkF9pjA==
X-Proofpoint-GUID: VdTOw6FC_E2EPYdTc2icX1zja2VS3h6i
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b162a38 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZBDXDFpPSozQmmMQwUEA:9
 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070007

On 26-12-03 21:36:50, joonhoekim wrote:
> From: Joonhoe Kim <26rote@gmail.com>
> 
> On Thu, Dec 03, 2026 at 04:21:07PM +0800, Peter Chen wrote:
> > would you accept the notify solution from PHY to Controller? If you
> > accept, do you want to implement by yourself or could accept that we
> > (qcom) implement it?
> 
> Hi Peter,
> 
> Yes, I'm fine with the PHY notifying the controller, and please go
> ahead and implement it on your side. I'll drop this series. The
> Kaanapali DTS patch that adds "mode-switch" to the controller node [1]
> is then not needed either, and the same goes for Tapas Rana's Glymur
> patch [4].
> 
> A few things from testing this series that may save you time:
> 
> - On SM7250 the clock selection in QSCRATCH is lost in system suspend
>   (Filippo's "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" [2]),
>   so the controller has to apply the selection again on resume if the
>   PHY is still in a DP-only mode.
> - Plugging the monitor in during s2idle woke the tablet, and in both
>   tries the new mode arrived after the controller had resumed. I didn't
>   see a switch while the controller was suspended, but I don't know
>   that this order holds everywhere.
> - "phy: qcom: qmp-combo: Leave the USB PCS alone in DP-only mode" [3]
>   (not yet applied) changes how qmp_combo_reconfigure_phy() powers off
>   the USB PCS. qmp_combo_typec_mux_set() calls it, so it is next to
>   where the notifications would go.
> 
> I can test it on the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with the
> setups from v4: a USB-C monitor with an MST hub and a USB 2.0 hub
> (DisplayPort over four lanes), s2idle with the monitor attached,
> plugging it in during s2idle, and a USB-C hub with DisplayPort and
> USB 3. If you'd like it tested there, Cc me when it's posted.
> 
> [1] https://lore.kernel.org/all/20261112113921.1143-1-26rote@gmail.com/
> [2] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/
> [3] https://lore.kernel.org/all/20261103135051.1668-1-26rote@gmail.com/
> [4] https://lore.kernel.org/all/20261117113834.925310-1-tapas.rana@oss.qualcomm.com/
> 

Hi Joonhoe,

Thanks for so detail information, let's really helpful.
Prashanth K <prashanth.k@oss.qualcomm.com> from qualcomm will implement it
and send patch set.

-- 

Thanks,
Peter Chen
