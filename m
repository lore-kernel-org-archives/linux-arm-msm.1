Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420303;
	b=1vY3PyJ2sVlbbeajfSuEOFmxZevj3LzZy8ZJskVRd5le4iCMkI9LktJFiDGxJzQXWjNK
	 GMZr5aH50O7y+7BR/ojXY0gIlILMV9vMBXogNmOH/FrybFeJ9T/Ej4lBeqpumoHVA12Me
	 bU740Ub9CNsai6G+ZF7DZhzN7DvrHSpJeewojVvSmZgs5M4Uw+bc3JF+NOH1Rjls2Ou8p
	 ltz10Tj3HKTYud37OKKli0q5FkIDfc1Oc3s4uVNVf4286Ut0ewIxbGC7TB6tAaKJaFbdL
	 FwE0dJDDuLjmRyUloRp1HiSbGrnQGHtvtbBusn0HXv5aocud2RwwVsIVvpHBuIRhu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
	b=iC9bavTfElVtzA2fHR+AW7dwnlICzE7vT67zyNhzy6ci0IUBnIqSoBqg0qWeWtiS6czh
	 MWVJlj56FPl9YM523YAcmqh4XOdZ6UTVqutIGbiP/Uw94BvTBUwvjRaSyfnDDB7XEirb+
	 0ElO1jfg8/fj0nzXEyiKtO2QxAfGHG2dcxn5MmzQN2sQo6XSM4Rx7xOpbt2O6px6ECVpQ
	 oWb/c5fNybhxNXYYDv4ukogFWCA+Fg8E0ZqKq/Ve+Cifn/m3LH1cKIljidmUmzDLi8KgW
	 /U50QDe2v8OT1TowHkJUY2foKKuW/2cbPi+sKafukuBJLdRY07a8Jf16hZxFu4Of4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fR0RSi/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeuWM3gs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3149606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3149606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fR0RSi/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeuWM3gs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qGRg009168
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:25:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kVGUMxom/N9IxGhADeqve2D3
	qiOQthY/s6br+cqwGW0=; b=fR0RSi/RUIB+omktOQkRUxNRU5Q8e81lBJsXt06J
	JuxRMXkhvSnl1q57A5+SWFNy3AS/KuP8+8rjePnvnwQEwP/dmI90qtcDQHcf6RXz
	775BEZq2wViSjEL7LtwnfV4k/PTVHI5uPjmKh4b1uaQHswfmrV/CfacRfviwAMAK
	wDH1KgQP2DatM7BFPm9UDzzRFgZAWebGy0rUHkoMTIyV7ESW4fCbmIDZQWRP1Apz
	rk+kph8PjnEsYgZdkcshqQYwaa8b6GF9Fio362C9MASmKkLzaNdMZaYBxBxu/5rc
	yeq/USdP1tP+jpZ8LnnZgZf5J/XkFgIGLJFWeKEbJOxqTA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gfrc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:25:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e66b88b31so3406481cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420301; x=1798025101; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=MeuWM3gsG7FM769D43W5kQpiKRhWRnjFpV7+3kMQ/k+HKY2+B7/Z+Mm8uSR+eebMYe
         9sxjVfoHYN4f3uNu+iZOQ9URZEWThO0DHnhwEyZ82usclto9xt96Aws3O1KE0IEBz11J
         SVKueMEkiHw0QPauyzE/G9Jn+8uJg3Qip7WnKipKk14k8zohBXOINaE0iezym+zzwLSL
         LjYrf7XjvNpQas/Q0rBtyzxyZ/AAh0bzHVyBlnhDUO8omi4BTb8CuQTzI8hRlbI3Wdt3
         fyR6Reg9jy/LSVhopL0cazGY55ecB1zyzv0CmGuBdiNSrOk406IfVpi3LY3fg9Yi6XZJ
         XFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420301; x=1798025101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=JA//hSN05XWmvC1e4ZhMYX8N/S1lJ5lWroClDARfeYSS6bvdO0M8gvyinIjZGj0IM8
         bV12erQDvzfYqLKDCKBmDrMXa7rU0Vg5DSfCRoaisieZxuJbkTadCCHwzRlCYDm5kg3q
         4Ov9wF7mX85Yf7vdifb6bpsDPmVHEZC/VJBAcV7MJd1Z3U4gL/gc8xo/zOTrmkqKn76u
         2GlJn/EByQd2gngp2VI7F4jOnskOHEsCd28k1CmKeM2szDwhIiOm/EPCDQjBe+remrRJ
         uODekq7InC8NoS0cIn9jwbXvAf7NmaEjfEH8uXYU5wPMZJLKWCjeY7jlNgFHsJdL/qq3
         70Cg==
X-Forwarded-Encrypted: i=1; AL+hErET7g+VHceOZHQskLIaS6OVN8EJcqjFTUiqrO9WMZ948jULS/UFqGFSO9YLu0KGb2WCjeM3QOWw8Q8mYOcb@vger.kernel.org
X-Gm-Message-State: AB4q+uG4C+mYXpREiIqywKYQdYYRRtDQUm3FlF6wUYUZA6qsfObrVmN4
	F10/rO+XIsUuY9v3s16HNKIDR7w92NSEQ/gWGCEQgfCzakhiKp0PrTlhPxLq+itm6ddN9pdi8gP
	7VvbMZdh+2HEunU44rzn/V2sQ+YKtLibZpk3CUh/Ho2w8dt0P7wrhH9ZSxyGbBfirsK1u
X-Gm-Gg: AZFdTZcRPEuLEIhUwP/0k6/Oj7p0jdxh/7/Pr3Oh9Dob3/zsry6MOsWxnANoYhcFKD/
	qTqcs5UaKtONJ33AqQxyryHRf/1Sm7v3AHKF8/U5aTzwn+k3lne0LNZ0yPu5Vh76CJe6/SutpU0
	wRbeS/5tB+/5N1T8M9IJFUCxjr+sePWWYNbAvPT79DAS4nfk3rUykkzXQq5mHcIcLlrKMoJeCWm
	bQabMlE01Tf63wk8B1hqCFoMB30bqHLkTAHppUQTW0azGIyW7EWZiwC+67SUb4NiQjFqBYsqK0e
	diZg+cW4bt4ZSNBMlsN3RrhhE2bf6+2anoFjR1dHlj5wvYEY9oYbGu0s95c/d5NHBxCDzG65uA2
	HmIu7tjbyz96/FDp2t7WKvaIi/9P1u+hcbSthteIHWi0w/Gvdg82yOXjsvGIwN4XdkAT9ivRRYA
	Eo/XNedfbW+wZCDz18eI0pVhqWSDUYLVCTewNo+lFBJ5YO1Xy8ND0fC4U/QQfGwfd/YP1oM5F5
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828961cf.73.1797420300624;
        Wed, 16 Dec 2026 03:25:00 -0800 (PST)
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828511cf.73.1797420299936;
        Wed, 16 Dec 2026 03:24:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df374c7esm5795991fa.38.2026.12.16.03.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:24:58 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
Message-ID: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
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
In-Reply-To: <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
X-Proofpoint-ORIG-GUID: VECY62vSkR0O7PByeyHNFG0RAbP6ZrQD
X-Proofpoint-GUID: VECY62vSkR0O7PByeyHNFG0RAbP6ZrQD
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22750d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=WnQ_bxl267RmYzO9YWkA:9
 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX96yuhM2Gq1yK
 2awztgzkjypw8DFwjuxkDWj3/JDHLo6uQmKhrfcllwMWnzitlFYWErtoYhC2sWhjZK/zGgKAGqA
 31iOfCM12ys7zsWiPXJXw1sppWmBeDI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX61+2O/Y1mZs+
 oST010O+47XHXgRLHGYSGWINrDJVdeXxt50F0KIsRhA/a9ZOeaooE4LHBf6kDH/AOJb3UcqBMfA
 ym6sCtApf89JQ3bHFIrNooQjkKhYauaT6O6R+WeCJ43MYmvoszfiP8RbFMZCYnHZH97AtoKX8o4
 CFZN0EZVNtAWinD1Nrb/Y9vk20ESXaLfPztuZXzwX9PiF7NHG3XVFQhRJkn5GRMr15jA03AluDm
 C30FjEBCJobTF3o4dTNSOKghkEz+KrO0xSDhNk2DOjw8F3LMxkpX9AzbAhUv5kJAK81ukhsf6YY
 SynKHdGzPthUX7l0jC6zzLOH+dXIF8DuvUBojZ9YIB61frjEP2OOvk08UNccEvFBi2CVxR6mxhY
 ek+AqnytQFtAGUuhJOBCUHBXV8cvWcqggiS7hvNvZFhxwlB9m+BUDWcdKx0cxULxrN6B8V5s1qU
 fN6X3jPThQxr4D6TuoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> > On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> > > The GPU on MSM8974 has never been usable upstream because its IOMMU
> > > cannot be driven: unlike the MSM8916-style instances this driver
> > > supports, where the secure world owns the SMMU global register space
> > > and the OS programs just the context banks after a restore_sec_cfg SCM
> > > call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> > > up its stream mapping, so attaching a domain leaves every transaction
> > > unmatched and the GPU faults on its first memory access. Verified on
> > > the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> > > secured instances, while the GPU instance exposes its ID registers to
> > > the OS (IDR0 0x78034404 / IDR1 0x10000003).
> > > 
> > > Add a non-secure programming mode, derived from the downstream
> > > msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> > > program the global space at runtime resume instead of calling into TZ:
> > > clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> > > SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> > > downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> > > fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> > > the downstream terminate model). The stream ID map is per-instance
> > > configuration data since it is not discoverable from the hardware; the
> > > SMR index allocation keeps ASID == context bank index, which this
> > > hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> > > msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> > > requests to the L2 slave port, as the downstream driver does for every
> > > context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> > > driver never needed to touch it before.
> > 
> > At this point, would it make more sense to retrofit this atop
> > arm-smmu-qcom.c given all of the differences vs 8916?
> 
> I'll take a look.

I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
depending on the firmware. But, I guess, if we ever get to that point,
we can let the board select the "hardware" compat string.

-- 
With best wishes
Dmitry
