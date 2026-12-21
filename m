Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863982;
	b=5FMy+0EeaqUN1Sa5QY7jQsv+I3XPc8DOf0VL1J8tynGrT1YB1FwFM+v7yyBK5rcPCiWO
	 yiLqL/pG9AQx/koz0K+dE5B5K4jmBdHXWAiBtPCzXcQTzRolF5o/WjfmWwop19opsi1Oh
	 LX2CF9urGZw7l7aG4zqoMTLHvcnPYhnXJhDByd0MR63peb2YaRlFqrBdr6ATTIU8l+xL2
	 PFZIUitj0f6pLxBCrlzvVAiLsIb/94bZikmkZAKjfI14HH2jFp17QANBVvt2e+wWfXBSd
	 uC4G2ptD8IfUZzagHDeu8NAESGLXWs4ObNJqhIM6/Tp/HptCCI3yc4aRzZELZC90dwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W9Zug0tX+qQi2pIwHwyVvMq3FxVK1NWR85d1KqPTWHk=;
	b=m+3h+5+k2R/DOfEVebSNHRuAldhtTehs7upRPxplly32Rg2JqdznBSXwiFvCoVFz/DtF
	 /P8LqIecjo8qCVKn6xCQkNibP+3nX1LLoL2b1X5Xq4MyCtcb4Y/oFPX5kJoyQQ5nx9EK3
	 lpbyjbsTPC9vFUz68+y0nSVqGFwX5dPRw74thJcrVJiPWMqS6acXrjgiQQniFN7GG0IYE
	 Xjv0FaS/bkxPhBKyJopgUNf+A0o+cJhnQZpv4PVQB1p/9ZUA4eihfVdQK0Fge2RxeK3xx
	 e7QJo6SRoXPGhW04XPwI4L14Ta/f9rBTOwpAR0zH7LFhJodCWAG8RnUoq6nVDYZhzzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrHBOAZI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AH1kkW/J";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F1B606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F1B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrHBOAZI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AH1kkW/J
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVBnN2349950
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:39:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=W9Zug0tX+qQi2pIwHwyVvMq3
	FxVK1NWR85d1KqPTWHk=; b=VrHBOAZIOGIxYm36CheAw+IKTAr1SnDKF+2f4+OU
	7L5fKuaaJjxaiFVSgv7SuA9b+87qk/0ZA7rW9XrY5K0g4NgLe9B8OwD6OhxsYjSh
	MOTm1pltKIoFys9wFY2Iwj/PYrZ4Wc9hg4Hnt7Qdr7icYxzQB2VdHHOrKRfCsqZJ
	uBvzF/U6FF3zh3ssq8Rclq36DdzjeEXDD01L4SV3VTUppcqy0KklaK13lVUWpy9A
	1Ua82PWYS8LzeuH+kU/s+pG5wSHhVaN9IbxkVmv9GzqNyokHCYzwC4EpiZ5KTCAC
	mjj7XSZ/jFT39LFb2DsqiaG2A4K7ZY0Z4yd7r9ke7ffwbg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9jy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:39:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95266775625so338129885a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797863979; x=1798468779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W9Zug0tX+qQi2pIwHwyVvMq3FxVK1NWR85d1KqPTWHk=;
        b=AH1kkW/JzGuLWjSIGX37WeyMzZpzF7K4nKGl+zemH2sUFdxqRZQh5jHq4RsT5Jcze/
         5WSwTFSjolwyjsvFm0RzrLx7G2iYGTkLK5j9n/HfNo8MqU2AOSYZ/aeUSEYf4NM3+Me2
         Ml6Vu/43C+0hTC8/p4oHMQctijq98k6RVvPcFXfq8ikrXQ7Botq+60US517EvCHttX/l
         n+3tieHQykcOjFH49uvgHbVNy6cjp4TeTwFWCL5+1qWt0xisCbHU7rOi9JfoTBlyuhtX
         YzueQMxsw3gz0Z+SzlxYoLdJQtT6bQ+2ZgFUGJfQ/R72k8Yy8lqO0GAQVDooutVRCLPf
         MD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863979; x=1798468779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9Zug0tX+qQi2pIwHwyVvMq3FxVK1NWR85d1KqPTWHk=;
        b=x2vfCfYjDh+bALWyHevArZTgGS1ZyMygbutV/2n6J6Hp6wnYe7uxI88sDShPuJ6jaq
         EbF7XsTdkRIhkhD8BOrUsSkxcdXjQSoWcmEnNbBojvm67RIMobctnR6QUfBZ7kNnCu8+
         nrctB6tI7Y5wWSC/DAHnAGeMgJrUhHjtiVD6RKjzl8Ti3aoHt94nFDe3ms3bxb1BBuF5
         NxlsxZC4an78UIFQHt71mdOtp9aY9VEwf6iUSu47zSA6RVNnsGSFSvfrs/UFCBD4jwlE
         /nzlS3vr3OjAIPk4FjMDtnok+te4RRF+IkpPL8R357SnhuLRiMm3scj7q5J7K+QNgTEU
         viaw==
X-Forwarded-Encrypted: i=1; AL+hErF2GJASIR61/+/uvfxybRnMTNw1vn7fZPioHmuwpwjndaoKkh/LLz3+F6vfCtmlSDp6dJrlJbeD8S+ijCmI@vger.kernel.org
X-Gm-Message-State: AB4q+uGAlVc7I+WhlBUvy4KADS+UKRViUTUo4lCdeqgFHUqTyR8zZbcF
	aVMzwwrRAVoChygc2KFDbeX1cg6QmNX0UCX3cMwzKipYSfQK0glnj1zUfVbFPqBNDIhV5qt4WKu
	v/D3jav4iynEcjwFQ3uCQQDhM+nBHvuI7alu//0G3VCdNKu9Ibi9oPvTsEEmLMNpDt1lX
X-Gm-Gg: AZFdTZc6loFkYElvXDtGw0AqTiWJsSat23war/iyrMycdwdWU+mfKPJl5z8Qik4nlPf
	ny8W37dAv6zbUaMrxURvrZ2vaXvjvzMJhKZWVDQNSWwz8QAx7uO+Nf7fZd4c3eLc3lFz+Mtkw+l
	W1q2A0eRSK+HvpjK5clzHnYeIjjv8Y2H+gk5MkTQXyPCYaTJDjQbzM7JeLlSyHxaVUw9M6HqBhg
	1FTUvmL5AeZaWfaWfa+5hXDnhQ0AJeIwXdXEILH3TrwrTsIoEz9rua/52k7cmvbI2sPxzmtb4re
	yGqQ/8OhFXsxrDQKK5PrCHshLWIM9OcUuWGPADDe5yZ0O/2ucmwp9TqtwzW/4TY+bhp5tN3zxUC
	zgF7ZsvXnB1HR2zJz/K2IySIILie3FX9itnjyBimMvdm2vAG/hcv4lLocfP/oVp5FKDKk/n8pVO
	OumqcyTSC5U5Ahu+0XLhLiCCSe6VIBBRkbMquG6j/SBPwASoN2QHReqJiFFJeSVsfZy7q38cD2
X-Received: by 2002:a05:620a:3712:b0:94c:8fef:6d5b with SMTP id af79cd13be357-951dde97fb0mr1444826085a.36.1797863978846;
        Mon, 21 Dec 2026 06:39:38 -0800 (PST)
X-Received: by 2002:a05:620a:3712:b0:94c:8fef:6d5b with SMTP id af79cd13be357-951dde97fb0mr1444819685a.36.1797863978227;
        Mon, 21 Dec 2026 06:39:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b34sm1432664e87.15.2026.12.21.06.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:39:36 -0800 (PST)
Date: Mon, 21 Dec 2026 16:39:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Marko <robimarko@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, ilia.lin@kernel.org,
        rafael@kernel.org, viresh.kumar@linaro.org, ulfh@kernel.org,
        lgirdwood@gmail.com, broonie@kernel.org,
        angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Message-ID: <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
 <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
 <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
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
In-Reply-To: <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX//b5lvX5S1g3
 6XXQxGnrqN69tB/jLv0ztAPF+LVEcjCkod45fws1pPaTat0WbhR+Ks4y3RKsSnhdWLmKRqFnGEx
 TWRP1cuRJLueezzHg1u+TvtYHNYd7Sw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX4Cf3n2Lz07hi
 KVPRhjSjLZx/TaUIP/X05sEWbM2VyPyTb3YnWGlZZukpMHq+2AgJpNedYZZPtc82qAaDP5ghtFX
 EAVXvUrQc9sBIsfaZgeGziWXGK0wzopwqjEUPMYKNtoq+0BOd2iapln5onP/pRkGRJP4Ty4ZmCg
 yX3w5L3+msK9mqweRDyjb2v2ZABS/5DQvt3xF39fBCAtoqG0+YkC5eetd6bFyhm6AuVBVQUx40T
 lN4hSQ4G8Uc8NU695D4irYtLy02aMOvHYiH1P54+VcZm4m/NuLzCpNI29WSObQAQ5kUd2jGwCYJ
 yEZyD8mQbwW2PWSnFZAhRuE2G+83Esepp+zBJa8vnvQx2hjbTLyCpY5kxN65w2anjFNRQ/obh20
 Gp0G/90B5Fpj6c4AoHt/Y37OTs5jTzm8B9QDZQGFbL4WczGoieHB1I5iuKhdNavoXtLVQNenAcV
 32RUeyk7DYFz+FQg0JA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b293a2c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8
 a=pGLkceISAAAA:8 a=jTa8OTvO7E4vf_QxASsA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-ORIG-GUID: TvEnCGJo7ZJV9QOMtXA5x3qvQSRXiDj1
X-Proofpoint-GUID: TvEnCGJo7ZJV9QOMtXA5x3qvQSRXiDj1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035

On Mon, Dec 21, 2026 at 02:52:16PM +0100, Robert Marko wrote:
> On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
> >
> > On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > > <konrad.dybcio@oss.qualcomm.com> wrote:
> > > >
> > > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > >
> > > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > > domain performance states for CPU frequency scaling.
> > > > >
> > > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > > for SoC-specific OPP selection and array power mux control.
> > > > >
> > > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > > Dybcio.
> > > > >
> > > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > > >
> > > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > > ---
> > > >
> > > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > > that?
> > >
> > > Hi, I saw the series, it should be possible to use that as a base
> > > instead, but it's going to need to wait until after Christmas.
> > > I am worried that it's going to stall again as it's quite a huge patch series.
> >
> > I need to take a look at your patches too. Maybe it would be easier to
> > land yours first.
> 
> Julius found a decent number of missing things that he fixed, I
> planned to send it as v2, but then your series was sent, so I paused
> that.
> The tree that includes these latest patches is here if you are interested:
> https://github.com/robimarko/linux/tree/qualcommax-next-20261211
> 
> It also contains IPQ6018, which was planned to be sent after IPQ8074
> CPR laid the foundation.

I'd say, please at least proceed with v2 (at least). Mention cpr34h in
the cover letter and let maintainers decide whether they prefer pulling
a smaller series or a 70-patch beast (making it to work on several
generations of the hardware and also for both GPU and CPU has its own
price). I have a few comments regarding your patches (posting after this
email).

-- 
With best wishes
Dmitry
