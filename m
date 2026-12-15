Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343513;
	b=zW/kBFg12Rh2Lph6hHKGjwx2K8pUvslmfeg3VV9cTMuJhdWdmWJ7fU1dpWXmCXX9peBV
	 vlHORSF+MNk1CddIREPyOhetLVz6c6qcKswqZF7tcYqN8rEzKddoiYuZj2akrV2Pw+Tnw
	 KWvCMAeV+Jj7EeuVlBGbZcprjdZYfN/wuY5ZOS1sSLNbOpFnf+OGVKbx1FsHJbNL4N8YE
	 pPFpM7FZK2OYHhbsm9pKgp8gkMVEamPLr1cPbCnRNlEYhloFUP/Kl6mIjrdYK+WNh5ba9
	 uavVuhhOG2QPDku8J5nUixjUMH2+lkuGOUoOo2Q8nyjeCCpedxtNEwDCHrijnCXsK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2yp3BdvDPiPeouYsKNZItKk+N+D13DM5nzF28tZzDes=;
	b=2pR53szLECSrRVx5VDgTs2oO1SJXx2E3PGQRF/Oa5dGG2r4K/r7I8llztl4/Jf2mhicR
	 WlMzMk+BSHc24/Df/TKqXDYpxwL58zrQvKgLw0E2YVDL3knJK/ve5aHtc4vOAwwoq+m0y
	 5ll5e7u4NotMZLZTbWA/W1dGhj7mudtWGMoyn3J6CmVCJEsM39da6+o88WV9lSCw3pllQ
	 T8rP08OWvxdcS+Ri3NRvpb4OW07jQz4kQOCXmM9lp75ubLi0FPSaz8nfWm7BOA0Of1VMG
	 CO9/TW0NZ+zgzzfKDYHirDc3IgjuE07ZeY1ZsOtyAx356rqsNm0TthaGwrbSp+mnM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e/+r4YZm";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcf5gZef;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BA0606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BA0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e/+r4YZm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcf5gZef
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fB54091065
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2yp3BdvDPiPeouYsKNZItKk+
	N+D13DM5nzF28tZzDes=; b=e/+r4YZmf/UqdSRam1Tv/i7rxai8m4aDSurI5lcQ
	R72l8d6Wbu2HpmNjbNsx5rwH1TzEO+S5lpBQI3UI7xNBRPHu+seZEYvKOhLls7k9
	BWk9LjuNA6r1EBIXv7UgNmdH1Al/Wr7uqzPE84ut5L7d1kJG+EH+vqST+C6gh07Q
	PcRnOXgvrVsITIWpIp3USrmaXeYuIBD8ZWuhhir2Vq+qrhp1i+DO0Vaf9sAtBBaX
	yH9dIJpw8bHv7KE1NK6ig9ubAcJa4SSLO8FTIkwMLzSKcCpOLNhr/zSDQEY9wTYw
	3AjyAQeFlJ459gBjHJvapWIMq2CjH+VjWNLXLVDTPgtM0Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbqbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:05:11 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso687272a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343511; x=1797948311; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2yp3BdvDPiPeouYsKNZItKk+N+D13DM5nzF28tZzDes=;
        b=fcf5gZefI66XiAEwhsWhFR3fQz7Ml2pvDo4zGcs8kKWKA9oeO4i9jnk5ZW2z9d+ANx
         Oiq8a8ZkbhxdyPkTexHmuhmR0gYPtrRTTu06gSR9b4l7kHlIbLuSP/eDi94c78tCLFsJ
         4jTXXm41ffRgWAw9ZpF0if+ZNE9eTy2Jt9I4fBMjVnHeevDsfisWiS37kYcq0SVuLbf/
         At4c5DyJms62BdxYp7F+Hitre8m2Yw8eE45ntJEY5eyfUbIk6Q1UI7vSXEXXpQnbzwup
         GAqj7Y9MTZ1Tp2h8pk3JNg/v7OYaIfeZ1H9JsQr/TN7yzgD8AtZVsBJSu6tD7aHTJ8Jn
         WTwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343511; x=1797948311;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2yp3BdvDPiPeouYsKNZItKk+N+D13DM5nzF28tZzDes=;
        b=a5nmdOx2m4lnghdeFF5ksk0v5DRIEQVGODIO2iK7xm+gVgFZBBBmDOSP49GCQDzpGJ
         3gQFPZk+hrK11IPbIO3lhY4dTnomIaFbQ2rqQ6bcVVnFNSKoBL0qVSpckQEe93BQBsou
         WBJbPtuhBNqRUD0iFIwOGRTJClPOsALDBWwNIrOnSagz4Cp29xsCkFYEy8JI8SF45hc0
         pxupVOXveLW+Tp5xSpDFyzIsSgk6Va5uKQEsU10M+fhWZB4Rz64qrVQ2k5A6OmAzS7MS
         //GP+iCCFMjAa0+cMNNQESzHuU0stYt9mOxPkNeHMcf2Ou3X+XM+cjytyu9rDsJ93ks2
         812Q==
X-Forwarded-Encrypted: i=1; AL+hErEwAMBmWrUg6p/6LRBwGohACnCsYhV84ULuI1zlu5Tnb/p7sv7oedGY5vpICVAahn5yHtR3f4Aapv5oC0hG@vger.kernel.org
X-Gm-Message-State: AB4q+uGewkgT36wqhy4q5hj57GVP+eUAlzYSmi/k+8RSlAQioPWo8G+m
	sMxwoOdEW8pvdVzP5cjEdZ280oqaO+MY30f2FKTSndyUuSItWoAfWNXvXBSp3xoZLG2uOXiMfHS
	LIcLcUHF6JtSVTf1SjEl44O2XAuEzi7N+FwdyK82U4UigVNtnIlskJf3W+geeeWLn4f9PNJAnG3
	q5
X-Gm-Gg: AZFdTZc5RRmCpXHvJrj4UlRgJO++kbU4pwTFqLvEV6xde/diJGJAKz+DMPU4jlB4kQ/
	0t/a6I3PvcLPqU8kBvTZJRKrJw9a8/QYaSyVbNPxGxhXFy2nNFz0k0bpWr/muZGSTF8SkfKmn9e
	NgPZmeeWOdpwQiZESPX1W1rSCyoK6LfhIk7eivcyC6DFecWSeeX3nb4m2mOnld+GeTzOvn6sk/l
	e3/r6n0b1y+O0vkrEWvOMRSzvudFDXNyFHUPktQUJPGqj5XuolFe8EzC3mLJK63nkgKM/0gIld2
	5WAZvKcB3FoR0k3n53ZUOwR91/s1r2awkNRnhjl6+kBOjOUbORmt1R3RTNBdrkmTZxu4+vUtUFC
	fka9JPVcFteFNfLI9gTiM/WZ8b2dXBQF8ng77BfVk2EoCVf4JHRLtV4eNHTvPQwDCE7HCVgLjnr
	jwJzHDVRDnaJxSgNchvZKXO+1+bw==
X-Received: by 2002:a17:90b:57eb:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b8ea02642fmr7500948a91.61.1797343510313;
        Tue, 15 Dec 2026 06:05:10 -0800 (PST)
X-Received: by 2002:a17:90b:57eb:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b8ea02642fmr7500895a91.61.1797343509686;
        Tue, 15 Dec 2026 06:05:09 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm2267357b3a.30.2026.12.15.06.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:05:09 -0800 (PST)
Date: Tue, 15 Dec 2026 22:05:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH 0/4] soundwire: qcom: Recover the link across an audio
 DSP restart
Message-ID: <ayFJEDy7LTZ0IJhq@QCOM-aGQu4IUr3Y>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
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
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXzqrDzglrUx87
 gL5RJGGBJMy+Rmp5rVcO03QAayUxYaK9bNXW/H/4a2joqNQ2tyzaEBziD8r+vZOby6UNjRv8CuM
 nNhbsuasHyyu+W00QrcG1APrCGM66Ao=
X-Proofpoint-GUID: tyIxQi2yZUtbn7II0hWlTQZzOzARC0_o
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b214917 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OQaoV4nq8vkKxvrDBEkA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: tyIxQi2yZUtbn7II0hWlTQZzOzARC0_o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1xuKSPRaNn29
 DRd9PuU3sQenFZ2BjsBYmA2My+G5AGDA2bHrmeNsEJR55h3ld8uIJu9MuuLJmEqeO1GKvx3HfRj
 Wh8NBQ+aGvMuMEsb7unTYmHlsipysWSDIm6HxhE7/uf+zXf7P07qK+Tr0Tu8cT0LnRRDvo1NZKw
 lsxVVsszUl1zehYD6Ndpsm9SiveTHn7jrMAePDsHJlbvNouCMBwEYkj21wPSug7Srp/nEoGBqg6
 3IeDBlu4TCY01sRKfBfl7jnl4YFtzwVUbCUzYep4aJAIn1GW19cBP5RGOq+yCZP3rsqgO4jTP3w
 aBmRQobr5ut5F1XSAxEp7RSUMCAoygMIQ/xxjVi/X361K6rI42FmCdrf2JsdUHAh1VUekjXPBWF
 KiVroPF66lKmivccYk6wKT55G2SbE7qMFO8aG2u6QEoNaAdQ110pu+TK9pPRr6qcARTcnyqeX/8
 omjTIf+dXVCBYOf4KrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On Mon, Dec 14, 2026 at 05:02:09PM +0530, Ajay Kumar Nandam wrote:
> Ajay Kumar Nandam (4):
>       soundwire: qcom: Reprogram the controller when the link fails to resume
>       soundwire: qcom: Reprogram the controller when the command FIFO is stuck
>       soundwire: qcom: Reclaim the command FIFO entry a bus clash leaves behind
>       soundwire: qcom: exit clock-stop after link reinitialisation on resume

I tested this series on the Lenovo Yoga Slim 7x (X1E80100) with
the following changes.

- [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
  https://lore.kernel.org/all/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com/

- [PATCH v4 0/4] soundwire: qcom: force runtime suspend across system sleep
  https://lore.kernel.org/all/20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com/

- [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse
  https://lore.kernel.org/all/20261214131721.52837-2-shengchao.guo@oss.qualcomm.com/

It fixes the broken speaker audio after an ADSP restart, so:

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com> # Lenovo Yoga Slim 7x

Shawn
