Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479645;
	b=e4u16tc6Hcs6mhXPLUEuaErI6NIS0sR9R4FCO8CFHssNSRxGJGiE3AXBgI/hIdkdtLH9
	 gsGJMEPC4EKl0Ms5r2TRUcNt01cSSKl9CfD3eK5EyoPaTySkPF/jVM2239jj0C0DIYmaq
	 EahSxgn2AXNrl0eUNC5PL3DxV9xc7QpBHEYXKbGnvLBxCGePucYMtCpKYBr0ilIRpcBXV
	 vsHJrSYbS+4pegR8bmyFWHE4jfJ5MjQQt/YB5JGlrhiUPeTI8V5DRqLAX70Ld4egSDFrN
	 oEMge8Qmo0pYnyPYRHXiWJANA6Ubs8lE25ty9iMuXGmbxamThXvez6J/Z7afAvkiwKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
	b=rN2xfskMwsk2yGJtN51xsvmcG8En+ygf+5LOE7k85X40IGGF5v8u7mBQajR8aULLCq2J
	 dacGTMvxkKMf60+9PGcYIMDI3RV6761z4RwpgbBTWuHbd+iggL7DgxE9WUIOwt/BR84QP
	 OEJJL5gafc4mp/syiq9jGgQkCxuex50WSqWm/jUgHsKjmWoaADP8c4NfquzsubHpreW3L
	 O1tGUnW7+cwrLc1jkMWC+WlcE5GvabzcVLEOMx2dylpiMSQutB+LgVMo3fLfYy07l3+JY
	 e/msWqotlaAaOskDERnlhBaPMApvpdJpNB9SvnKKozsHCjUPQTyVoW4u7fT2T+rLOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZiGSpD3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeIHQGHd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8353606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8353606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZiGSpD3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DeIHQGHd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkpTG344988
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:40:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=geFbj6+/tMqfOuyOpabecQaE
	+UaFkNEZvi3F/fVbdKI=; b=KZiGSpD39Q+sSFjz6SKTSIPSmGV28qNDkgNALF2W
	/SPM7NLGCEBStKrnoDCRvTSoHCiWtW04jvf613yJDQkv8XfXooSMcPFE2E1b4jpe
	hy57PSga5ovsBY7ZjTb4rS3VdOJ453fbfRnpOn1YfxKMQdbiH9XQTT/ecGN9jPEm
	t4veFSQ9zwthashyvpqNxUE9/WV+Xy1eppbqXcgqQg7jNsjckvi3h5keh2hNDtwA
	d/IdQd6FbieJzmjfWpTRk+yZjbcx1z4sR7MNa3t2dbAq8aaIqF+iason51ahs7Gz
	ztWHURyP/xWRr3UHkA54nCEgUL7uSQsWg0i45bZ9FI+iiQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junves758-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:40:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso1157147385a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798479643; x=1799084443; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
        b=DeIHQGHdJeCKMhHSIzvwE3Tqx415k1jc2a3uHPEUr/d8CERwmMkpP2uJwBi99ZlRxl
         L2l0ibGNFNNZm72PkdD1TcLwfAmGiFxeIUa1UNqOwQuC0HWxVrZ+pddIqWEyZmSJq9nT
         zSsu095io4E4dRhkKePTLWWJO/j/ZkENIcub4Amt1uldu9AJpbKmQ7fxVyALAXAcOJ7M
         nc6u8kolEnO29BJ+d2POLNtHpD7nZ0mUaGvff7b9FCp2NcU2r4nM4L9CnJsEGjMn+IN1
         KzmNYYiwDwm9NU1Paa1+zXLzrm43Vk9kb+AScl+rDhmoKHKps1AW2mQZprcInJ43aZXO
         alYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479643; x=1799084443;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
        b=qpOeCuxozaLBzIPOZ0Yyvxov6CNceEl0duf/ebBcfUZQUbv38UQIjvKu/E6PCjnren
         fQb8MXzc1mP9yQqjeEwL2A7/LWu+LklbqwvuD0AfpwUK2K/hYQZXl5cj5b/Ksnm3oPUa
         ZPWL0Mc4QYDBrqCkaXBO0kQaZCYbOBTNGeOdfKlZ/cDjBvWnHJHgzHDybnP0tJceB90m
         AvmI6csnHFB9b5JG4OL7W0RXtQSgvZF1TM4w3t0zImDsGnUNMVpo9Fw4CV5hpgfKisXw
         ba0QOw9AW7DIyx6kBgG65DSlYTdiGd9ctDG8T2FvnI54eh4Nqn+0UgA9am5Qn/UTBvc7
         kltA==
X-Forwarded-Encrypted: i=1; AL+hErH4jKMvcweCNFJOY+f/vqXrVNw02EaspCxnzCGmzwJmFAyI+Kke7pnUMBxMEc0l0DhkuF7RBcvzOUKuGmCK@vger.kernel.org
X-Gm-Message-State: AB4q+uGPihXU7oqvAit4Ec8iCVOJEYYTA26XKyTVryO7FC7dQQv60N9Q
	fbGXY0GHa0dOtbI8N4VgkjM3mbHpH1eJ3FNJMoNCJoPIvaNbXN/JIo8+nXXX7uO3DY9HD3aNAMj
	LECyXBR9Ky0n/hnooqlhWkZWEQsOAomHJ+3fUC++LOTRW3WR+oGvxXVLbfUp7qkIQnuwI
X-Gm-Gg: AZFdTZeTQ4s1r0cb1hhZ87aokiKQCl5KABmCn7kO46QmfuEsJy+l9fIUoA++QFHipbi
	sEExJ1zHGtdhLAUygPwblt/aNP3ulLE9lNwFvH/+udokHZu+oa3w5+6QINVDjswP02T3zvH+hpN
	PWeMUkrm8B7LMtxeG3u72DCcMOoMJQgdUiTix5Xgi/ehOW9VACrQnYLPJdHjjW7BZyQuMJw24u3
	SDfv7zJlfNqm4/KJ+sG4hQqozTys40W2ISP2kmv+/4FfVCCorGpGmWWzyqJcKtk//Te/bLH1EqN
	M7EbFCMJUokBgcu+t0i/8/THqDyF8jknk269goQjikqMYffnBlfRCuJiJMVmh2eJz8NRQZpeBfN
	+8JkqC20VXN48bgKqNlv/B65iCbM6Ds78omhx6npXOc6p9YQOIo7HmFHGl2OjanaNWflCksAA9H
	7wgJ36zMvHOSkXQN0iXd8xm2+pTsTabOKRAFf0eEfgvVty9ZIGdklOtvLQnoLKlOJJQtQfbT3j
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3707671285a.9.1798479642612;
        Mon, 28 Dec 2026 09:40:42 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3707666685a.9.1798479642083;
        Mon, 28 Dec 2026 09:40:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c748e1f8adsm313598e87.37.2026.12.28.09.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:40:40 -0800 (PST)
Date: Mon, 28 Dec 2026 19:40:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        sarthak.garg@oss.qualcomm.com, pradeep.pragallapati@oss.qualcomm.com,
        nitin.rawat@oss.qualcomm.com, shiraz.hashim@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH V6 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support
 for eMMC via overlay
Message-ID: <ttdqaxazoxyiih5xuoi5lfqve27y3lhs7xu3uonusokijj6ry2@jxo533t7n2uc>
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-4-monish.chunara@oss.qualcomm.com>
 <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
 <ee680ae7-ea65-441e-8a10-051ef312dbdb@oss.qualcomm.com>
 <a666b830-dd34-49f7-93ab-febbdb0143bb@kernel.org>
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
In-Reply-To: <a666b830-dd34-49f7-93ab-febbdb0143bb@kernel.org>
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b329f1b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=JVChw4tTALy3NKj5S0MA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: vJFJzvqD02R6YYJoFqs_q13tkSIsU0-Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX1XUklwNNHJaj
 lxgfbxv6mVK14ghsWNv4o9W9hBM9RrvTyNXAzVKLC/PuFfHh1JBIxRgpqSDX+wrrRMUoun+YE9d
 BliuYNXvqiLDpo1Jj4/7++GaandkxqujHSM1GJiYL4kKBzb9I2PlCIpdu7VEL9JJfjvCTdwa25O
 dQa76DuKkOQ9qmrj7qfjSUgQoZMi+zeMB+ZOnUYoWtmOVeDPfASlpk+4T+W8Ix5c5cNrwRtujde
 31y7iik/RBxACjEpOqPa7zHUzuyZ6z4avKUWXOQEXu+TaUUjsaH5V4ENZ4N4Taq+BCQ6qJe/vMQ
 PN1NjmM+n4bjt0it/TxxgdNNaTbuovcwtTVT1qKsUlujhuSRzbRsOgt/+24OLKuoksHxyqvjpB9
 WuFgrknTR8M95NQ4mBHyhSTSBgzG8vkyn03Ed9CJ+L4Tyje0IFkuYcLfCT6H3GJwL9lGyKN3MAC
 snUlCHRTJrRvPOohnrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX8nRJsy0wnyNj
 PRxCGYu07qoJOvemPeRFhvWzImgsTW+3mICJ6NOTyzO42jufqG4SEMoOdJPVlTQHieDQSAV/uZq
 v8E3dmlH1h7TUjdaxtOJNLjkkiMHolE=
X-Proofpoint-ORIG-GUID: vJFJzvqD02R6YYJoFqs_q13tkSIsU0-Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280069

On Mon, Dec 28, 2026 at 11:14:49AM +0100, Krzysztof Kozlowski wrote:
> On 14/12/2026 11:00, Monish Chunara wrote:
> > 
> > 
> > On 05-12-2026 19:20, Krzysztof Kozlowski wrote:
> >> On 05/11/2026 11:19, Monish Chunara wrote:
> >>> Enable the SDHCI controller for eMMC functionality on the Monaco EVK
> >>> using a device tree overlay.
> >>
> >> But why? Why would eMMC be an overlay? Memory is soldered, attached to
> >> the board, not pluggable.
> >>
> >> This looks like pushing downstream overlay approach to upstream.
> > 
> > Agree, memory is not pluggable, but selectable on this particular EVK.
> > The board design allows enabling the sdio lines to be routed to either 
> > of them based on the DIP switch position. 
> > 
> > Hence, the selection is required at run time to enable corresponding 
> > media. Since the host controller (and hence its address space) are shared,
> > eMMC specific properties are added via a separate overlay.
> 
> OK, if this is hardware dip-switch, then overlay seems fine.

Wich points out: Monish, why is it not written in the commit message?
PLease update commit messages to start from the problem description.

-- 
With best wishes
Dmitry
