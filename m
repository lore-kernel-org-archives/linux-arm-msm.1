Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634248;
	b=mzdgX9cqJj2oEGp201AdT3OM1fiJvOHq+h8RoOO/4NIXk07d5rmkCNdU2+PP1N3RxkA8
	 rKztvJ3xOkZJdcvv5+dY7yGSK1qKfUG/tyF9GZm8edbWUQu2YCp1NokcJ6ixT92QDdPjq
	 /NTsX8iccYbwTJHDkEH2g+frQ9OBDGI5pWgyUjwcfg4QHnUDe+VJ0I0KKfxc3IFIw6Nep
	 1f9k27wrqUL2HwHnS/slIj7chOFsLWDcLEZ61OiFbLrSziuV3jS4fHGG7hVV6FA/qQxkD
	 FOJ1N5Wa4D8iRvy+sT2TdXwdj72dz7HTtTzkxqlfQ++r25sP3NsUtbYqYkNti98j7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
	b=O+urc2bgnQlBlVWZQRZDTey0jozzX+kzJXMj0dqzc5e2BagUHUYB5/PEl8h19Hdt6FTg
	 WR4lyExsotkQUB2W4W7yKEzJmX2pUeqEKL92qSpFFTfLzFKvkuR29XhcyBTQqoMqvB5ti
	 x0H2o7TCs5dbXEEZmJ7DHuhEfR5KqCiqLzv7ikw6bsY6h4gtRGbv7+rU2sH/a4dyrAQiZ
	 2xG9tkpQ7SxFUzqDFRsv36KupW0Du9rLcdlfkpF0LLLQEj4V03Mg6y7MKA+QYNqN1wTzF
	 dn6hUaWQ5N4p3yi5tzlRNjSU6+J49OBfkM/4qcomzxMQmr6dP3A0dAEQQv6JJFx8osQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JimAC5mv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPX8i6lr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55449606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55449606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JimAC5mv;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPX8i6lr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jv8E1026187
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=; b=JimAC5mvZssZBp9I
	YRnr7BwUYY+uDyFS0wB/m5ulvhQfocPCEXjx22lZ4mPXvCAbJao65Yg2RVGfF0vU
	MtqpRfZP8icje9fbacFofjzQ1EhAir3ZyO3LHmBAaJsi9tkh/bs+MUFQxbinJif3
	XPNq1Z+2OntsDh3KxSK4JM8ruD4D5SSHOmGBSMjnV6vzO+MTCmE682J9xHY5mJCA
	JG5EKyYOeya/kQUuvZPkGbCrCqH32L5eR8EICck0GuLuieICPFCBtObO/OFpKhSg
	vHxjfbLZfMWu4K6idJ2bqaBWnReo9FWr3xh5CvBgvojXiaDnPNQ23tn7d2iy+prC
	lggBQw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpjqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:04:07 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c41fc3cso5983491cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634246; x=1797239046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
        b=ZPX8i6lrDGo9YnJyYpa1A7k+LaWWkqDbuyWCI96WBBVGjZFZUJQB3Rw8ihSc1/FbIH
         S1X2OO0l/SNoPdnEv/WC0kqOkLF05q2kqlZB2JLx+53B9v0vm5mveUZypK16ZYBzDsxs
         S7snLR9/P4Ua0IntqOa+bP8IJmBPI4uAyHS+drpRNE9r+ZG8fMw4FnInVeW36TGbgrz9
         31Ajz9KIj29znONGIMhGibrNt4kF5g44fssE6IanfDkGykFHtDjEZD0b8KZcbYjg0YU/
         xSnZI2ICGdpMlGXfM44okI2lXFoOO2YoRE45DPK6lSmRrO5Z1yoyjZNf7kHaiNY98+v/
         28kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634246; x=1797239046;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
        b=FW7n///8/0wgYfR+VSprtQXM4JUdf3WB+NK7krxr7JGmnzO8kaHHVkMtJRqdMYa8+O
         4po/IBzV0yCoi8CnMUXAhiuy1VtE7EAczeZJTbzo1F0vTaC6qblpO/MyGGNiVcTtQBw+
         Bo7lKEasDhqCNB+yZpbptj6iBRS9DOV6AanSiGlOPFfbs5oidYVWW43Bt4RIusNhLJ/q
         /coiP6XdRr85mjROmfftKff1EY30IUiehaLogU7H1IYtZS4TRLW7DgvAoa8NrKFgZsoc
         1pvaY1PsUFusI4AN69YXm0XatBKU6MOii+vesADnJFuJf+9dXli/yAslBDbobZaU2cn7
         JpZQ==
X-Gm-Message-State: APuU4Z/jZRhgMb+VvOHaUeUEpb2otJ9fq+14dnQtPBddeFYYFDKbGXmS
	FmI+IouCQ8kEdsiVtbBauGi0n0kJYunBpJoMvL7k7/ECGJ/Lxxeq1guESXnM2JYGdSGT0y/Qi0M
	4h6nkrLJnMnylAg2jG96FifKhlObpZOmjhIVww/KVg/qEhUgIKg/OIAwQ3CrnkNN3hhZh
X-Gm-Gg: AZFdTZdfRRIDXbU8ra/hoAPnyxeqCSHxX9aI7e1wPIEGQVhvlT8dP93Nclxrql11V9Z
	EPG6tF+e71G0hrKeJ+f58oxZa1t7eCVt3CDcpvBQcvvyeHhMnQ2i2+IguuQSGBI+hWN81chLPV/
	ELiDN/Y8y2FeXccaKDe4OZHQNvdy5lUQisrupSczNhnMS/TVxZ8yY21pk+knvA2MTz2OMtJ3yJt
	s8z+qKYxUMF26S/aTXihkeGtKY4GBLW+5IS9TxjWrrAHdW5MnGEC6Vj4Edh7R5QVoXsJkQpRuhE
	dOhh1B1cwBPZ6G8A6TzVOznxdmMNX4fFVnpvXHyRHTAcIm3rT4GKZcnAP2F7HyVeVhUi3IbCTOI
	UEzTOFwPxnfCnAGX8Fy/Zsbdc23aXU8mwBFPYyAxWUSGHzKZK5W2Jgajq6c055MlUK8Dq6g==
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr115428211cf.5.1796634246559;
        Mon, 07 Dec 2026 01:04:06 -0800 (PST)
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr115427971cf.5.1796634246168;
        Mon, 07 Dec 2026 01:04:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm407322366b.75.2026.12.07.01.04.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:04:05 -0800 (PST)
Message-ID: <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:04:02 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
To: Anna Maniscalco <anna.maniscalco2000@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
 <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXzCDdmgf5YGlL
 mlZRzL3FLCZJ4MLRo46k7taRM5P9WCePBMVUpLIgxK6uFBGFOcCrEudkR2l236p2oppN1WRFZi+
 jyewDvy/x0hsxk3eecrPpYf7tRa6YRY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX9Mhy/W54DCWK
 zn0AvAj1gxcI8Z6jQHe1aqpRM2vNui/ddJ9Xj+Kl2C9KBYUQ8pTgmo5uB6Oj7pZV/zBTNmebTSn
 KwIr6IX/Hzk/UBoct9qeC+EgRn5aKh8t6y4+um2lTIBKLwLCLZKEj2jLjnmt0+TgNLe0yAcH4rU
 36/vtBnnWF78dul6QDrtRBmZzz51miRN/YzEqC6zxr+tuHx7i1hsBAqgkBnh8XLQad7c9qKyfkx
 5Q2b/+dFVpwnf+NgwiuGdDNdX9AXd9Y7ps7TxmCPvPj3H+8H6FuUBx+wfXxBAsIJxsdcjgJOdzW
 an1LxNKWJ8KM8XPRq96/49qaNcGcvVl18rcKHM8O+j264d0FqaI4lCjzH/Y7K8LHSgWRyOZ/uVw
 39s8qymFGR00/aeEoSGCoriaRh1cTgr54XGaCEutWV9IfzHJKb+0qE9WsNOd19nMesT6GXLGHY4
 xfMU8PCH6P7DEXiTPIQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167687 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=sl4EHQDnAjwbOHLJTqEA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: P7ni_Y0wpipycTndsD7JCTwokLUPyTpV
X-Proofpoint-GUID: P7ni_Y0wpipycTndsD7JCTwokLUPyTpV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070025

On 12/5/26 5:01 PM, Anna Maniscalco wrote:
> Move the code to reset the timer and queue recovery to an helper to make
> a subsequent change cleaner.
> ---

No s-o-b?

Konrad
