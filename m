Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099190;
	b=t+SVfofYMOn3Q/2UB5ZU65G9TBBQ3QKdc9dQJsXu19ixTx/cy7CNa3zNrG7UYoovfRiZ
	 Y+Eunyg8HZIQ6Qtzar2ncthN0xKNML3CE18Ou7XFs2hKA8B4aSWF9J6j56o2MEATotzW3
	 d4iHkWLK2jZcI4CjpljUPEKBKRH0OZhrnrDejrlGgBYXXfR1C+UXNnwaQBDSSsXJchew2
	 VxGL1Vps/Dc2tG/+anLO2xfVdwueeWtDOWmd+gnMA/EHHHsMi5COHrrUwPijLTI06s2xB
	 kaSW8Cob94Z8iIYhsjmvjq6xOU61B0qMyeJ/YnWKzdsW8K/dl8UTiw21wl1VU89rg7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c8JaSw6QjZjQfDBH80oj7X9mv8y5zAo0LBamdKXN3U0=;
	b=jqjlOGQzmAjId/RRjHUD/TNn85SfNYsmJjPE+oUw4CG6VyljjY3tBWLJz2iEJ7HL+3Jo
	 rXHdfUgihOtPASaawgoV/icvq0ulSh1yhre6EFiqJz6PyHevFOqv/UfGmb1zGeqFMmY+n
	 3IsIfWWk6LFx9CO1d91mZuuTNKL2Aq0kANnsB9YZ/4oP0yP1yATSEjs2TNcpWzbW2wcE8
	 7T1GaAIkp7hPx2nFsgDcNhapBUF0wNzahN3TLeSpSzBy2igt3CRwfBC/A5qt0CYiTChBz
	 oNnkVG9Kjek9J0OPBPuCKbzOnXqdmmyyZFqFPooMDimYalOmmiFTiJX5UUzDUQzEZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohrXlTC9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fGtZl/dP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D01F606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D01F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohrXlTC9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGtZl/dP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Yc43027607
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:13:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=c8JaSw6QjZjQfDBH80oj7X9m
	v8y5zAo0LBamdKXN3U0=; b=ohrXlTC9dDc59NGJJXL4GTAa6ZWdhNCccBXVrvVJ
	EoqSK6SD49pholcOLv4/yJ78zYLehlh3a2I2gp23m2HquFoVAszk2UrkuhjUS692
	iyXp0quxVIICwgRUmgZvUKkRj0ux5Z5KCHcKFjhzqKRomaTATHafKNcdnliL5JoZ
	xphARuXkKGZQasXEEaz73bZ6e/Rwci48d47dOVuH46g5AawxE4vk94kxX9FGOfxI
	LREgSyKrOCAzYh0Q5LKkmbpOEjMVjNtK/EzK7dmF+AfSrh1KY3AxcQ+E7PZ4O2+6
	Pth6J7TbKidjimqMJBpGBunuUJ6f9ZyKOxkGgF6Zgxgv9Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv97b7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:13:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-537548d4bc0so55987061cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797099188; x=1797703988; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c8JaSw6QjZjQfDBH80oj7X9mv8y5zAo0LBamdKXN3U0=;
        b=fGtZl/dPUJ6ff8XcW8NXWJctSZkc2K7BcfWeOifgKY3VicWuEStdfz/KV1mMtnaG77
         yYKySHUb78b9EoKmetcjKRKFW1Ry0p5bwJNemp3ImFv3A8/xv8aUDPC+H0wE/6iXX2Po
         wqT6aS6kKZBi9v+tdLxaFuv0FIyeLbFOZYuQjjAvON72ssB4R8oL+ldMVtNkpTVP0OAd
         i6HYfTgxujYtTDRD6F9w4c4ciKQtYiHlIOd6efyQBa0myrIsC9evq6HW0rGuGqpM3zmC
         /FjiSFber2KGmtpAooF9Bn/18o/f6WyoLzPXgdCyE176LOZx6Q90youtDioMtbCO2jhk
         CfRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099188; x=1797703988;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c8JaSw6QjZjQfDBH80oj7X9mv8y5zAo0LBamdKXN3U0=;
        b=OyxmVrZfjHRqpA0zr5HGthCAHntB9rrs4I5OWy25t1SUrBKZHpGmUVR9Jj6gA4TrIq
         ciPbnNyilfDW0Wyv+Mk4byMWhzO07eBcOv6/w5DKmTRFgmo8rVs7T3+nTJR7GhmUnxYj
         GGrveIpool4Gnv9vdzR0NGHshnL7yLCI38KxRtYnr3WXlNkKmfxyZeS+QtSM0gGCS0us
         68IdD8xcoZ0PhY4IyFNNnp2c/uwTdfW6KGGPlAQJGxcytudhRfHmn6uuzEblw+eAyEv+
         Tmf3KbBLTsX+uuZt30KAFeCYiyyUXfHxTnXotwwX08TN0HWrSKvu8UFKCEWSY9qg8D91
         tmWg==
X-Forwarded-Encrypted: i=1; AL+hErFmrPXZ6OCJPJQlJEpNlraBTH6RFnNWaEtmHY1bp+gpc9/yh8z8ZGphb3OHTWOighyIzP+hSc6H6Regd1Wi@vger.kernel.org
X-Gm-Message-State: APuU4Z/oJSRnJlmVsQAgjHh8ZjKXA1NMCEu9XyGb+bwdibL8qUDu1zol
	rb0RpdwmLCQCoDX1rakRADk2V5+2oBipagYtT+P6X35dSLmPK6N2z5d69XMGIA2RoThWC4hCcce
	ZYJ4nFYVi8pH0QvZtJqYjBJQMpbKOCWl/bbCTtWsVOq/nTDXmDd4c4U2DZc9MeV0GHo5a
X-Gm-Gg: AZFdTZc2ruEyF4Z3nOA2CMx8ZFO0CYu5fx2XOCwKV2gaHVtDan9AnTlYCCIWiMGBxuc
	/pnQ3Yvo64aIxsRI2g7+zdhvCfHEXJUj0CQxp8ZzfJ0WKHmLggJdmg9YgwwjRzk6rESoEQi7n6h
	nnTPJIRzpTGQNEPv5csApsZjLpkTBHUqddpXzcfUBhNxXV/ASlwRwrgCuM7UFiEvvHDTi1bJghi
	AsblALB7JtwLpDYsWYuSNQmJCpELKHtcFtyrVTsHNziBh9/grVwQ7EA9+dP3+dBsozS1c4E39zX
	i4J3q4N5c2sQhSDl8ENuNhvxj/5rutmNYXNknDrdpqKbckd68jJNqO4IUprXtxzD3lqed7DKPlM
	jeDfGxG4n2Mr8dm5Inh/Mpysh3fikzBbKEfGB5TsGsmW0d5mxKcX7UFx5heaf3QPJVmwMdinGSZ
	RKXtL6Y7KY3SjNAGS2kRYbd6krm4ifjuU3/wNzMLVGCJb5xKBrypz5SAI64fMNVw==
X-Received: by 2002:a05:622a:14d0:b0:55c:6e75:8768 with SMTP id d75a77b69052e-55eab59dc1amr29345341cf.37.1797099188643;
        Sat, 12 Dec 2026 10:13:08 -0800 (PST)
X-Received: by 2002:a05:622a:14d0:b0:55c:6e75:8768 with SMTP id d75a77b69052e-55eab59dc1amr29344951cf.37.1797099188250;
        Sat, 12 Dec 2026 10:13:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaa238sm228414e87.37.2026.12.12.10.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:13:07 -0800 (PST)
Date: Sat, 12 Dec 2026 20:13:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] media: iris: sort out the 10-bit support on HFI Gen1
Message-ID: <bpjh2eiesf542et7jt7arxavfszs2j5xxrxmmjvbdvn6nnlg4f@ameuyufxl5uh>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <329c244c-77bc-47a7-b979-6b3c1cbd4706@linaro.org>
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
In-Reply-To: <329c244c-77bc-47a7-b979-6b3c1cbd4706@linaro.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfX1u3MbI5w9jXZ
 a6+Q8DXdzmj/fXTq2bU2yY/y22P0GvNF8iqUQKUy7yoFXd/JkXGPrXY6VAXJ+8mDPbEf41VBy2G
 d1P7AAuw15/tI/8IYbbAkIeJOUXNgI4=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1d8eb5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=Gm1jezuJ2khXiIhmKS4A:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: m6fztb88ZFLsKos8bJbyEtS2KNcuKCTe
X-Proofpoint-GUID: m6fztb88ZFLsKos8bJbyEtS2KNcuKCTe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfX2k3GeotqKlbR
 SgBoK5JHuXGz5yQBhnpq/1V/J1fTagaI51/hqDL2j+p6HhAsviPrmFtksNYNpnsx+R+83eueZXM
 n8pgDsyEjPpeKIg2nupLfqvKLbTl4OR8g7L4uRdx6tCdNjy69d9yuALarNkaTnR/rgZvYmXrfOK
 05M+Jv9rgqTFd94/ExlwpLoUtZtUexLjbpLmSVDwRtwm+bsNg9C9/FwHfcIra9FPmVZVVKDaiD4
 CdJWryRSBj4SvCNcB8y9Ziey7qGqbWi9NBINSt12Tsc2wbR95qKIoJZOcBA8swOh1i9til66L85
 /f9sm8QzuKe1gbuoknpXSoTnbaslCDC1al9nH9uxVcU+zVn8JF4ieqlEjd+TRTI0BG7rKyEqSQg
 fE1lP4faBn5/I0wvcenPojO1DHsUrihX7P/+wGWiLtZhYlnouHcoX2Q4oBKzTosddcwYEANl06t
 pnL82EuiOYIUqHHZ8Nw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120072

On Wed, Dec 09, 2026 at 10:15:43AM +0100, Neil Armstrong wrote:
> Hi Dmitry,
> 
> On 12/6/26 00:09, Dmitry Baryshkov wrote:
> > Implement missing bits and pieces to properly handle P010, QC010C
> > (P030+UBWC) and NV21 on HFI Gen1 platforms.
> 
> Seems we have colliding changes:
> https://lore.kernel.org/all/20261202-topic-sm8x50-iris-venc-10bit-v1-0-34673a956222@linaro.org/

I'll rebase on yours.

> 
> But your adds NV21 !

-- 
With best wishes
Dmitry
