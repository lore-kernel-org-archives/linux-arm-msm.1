Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348302;
	b=RF1i0wkN2x8y1nxqQmoW8XAd0RnaQn4Nou8B0bS3T51p7zEcibbwxpWn4mu8XnRUki8b
	 vp02nlHZZWThlGDUkAJ9eMcsEjoiYyeRzIBW50s/bgZgjkPdazZQcnra3eBQZf8QXzHnW
	 BHZh2Sc1GZZKy+qsOxj9M6S3Mm22Dw7jPLoMIHzCOLhyPWzUbURUEWjwuhrXKM06L/n3c
	 adYgyqtJ+m7C1Q61a8fHKJhrYPTskpoR9rh38ZEYEUOGX/EAcIGaULv9vEGQoJmWkBd4E
	 HuLMKRfFP1/7Bm6zz2wcsWRGWw4epPEClSwkW+sPPD7etiWZcD83JQaljVIl0byYtzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
	b=isiSjOgv+vEcaazIpRut84yM+zcBH528BrWcDsdrOGHqRUNNCdnp/CNzQmsRIEY21o9L
	 HwWp6MkZ2SHEDg8e2043puQzi1+XXJeXH4HxKSmyklZOSEDkenOqQLacsMVzGUxWPNMHe
	 GlUnt75pkBTY7D6nMEFtU3sfNVhq0/QrFFsbey4L2j/qxe5n1VeIBOqNVNKxNo3cBq2s8
	 wsqa6aOgS6+tTMHVa3RMCSu1v4lJdIYJqbQTnFuvYio8lyvDKMdbudydMkN8ZYn5ptTKb
	 2et4T5OPdqMQ/rG10hXI2tDI51k+cOHfs3wgJhDYtBf2quF9J+8NOT7h9u00mxXroUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9I8xdZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gk/SaVLF";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2216C606A322
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 05:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2216C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9I8xdZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk/SaVLF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4QwXi1378940
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 05:11:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eJhVEiy/ynP2+AW+sGPW9sCa
	yrZdoK3Ye6EgbZTiCEU=; b=n9I8xdZ1gFYARLN5a/4ENOs9Q4+AIuTwHV+7oGbI
	c3tCf6a86pp8vAaR9hS/YonYfSTG3/tRA+JJeSSaKHICQdIVd2Ae3mkUon9bAcLc
	QQSpv+cMVugMuKax58K2nKQ2LM6rE0DXC8G0RZGGFOcheG6nZ58Mza6KKRGT3Cl9
	nsdpOwqx1Rm6DuEsZWLsRSC+bIQmJgPDHvekMontJiI8FRPRVUTxjIfB+yKxkRXM
	99eI2touFNHu7ZcV3zCgNqEBLfEE4v81/QNuFEX/zPlYBfMDJNT+fI4piBomXwCk
	/EVd1DHoVVkn9aPR3h82rgb3e0oC81i5JNrEBL8jCPavIg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp25nu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 05:11:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so734006185a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 21:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348299; x=1798953099; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=Gk/SaVLFoDXUOBxFWLOywncwSzkwW/zKg05BeSxz4VqNyXWkY/8TWgjs4dy9eqIggY
         UGDt4BwUhyUC+T6ntcDnuCWXSNC1myXirLpYILTxf9UlQ4eIld8/nNI15qg5T0kOs1jX
         +XT3AGAgYywqt1zeKuLBLjypjW2zwcsiUi3mJ7myo/w+2ebCqeRyAEbgBr7jnwcvbaQs
         SzQp2tH30aJ6NKZIwM5sdtlVpjTvOklP1++QfGgVHlwGthtjOiTzXmiXGZs6HPwl2iDq
         XR+1Nt4XNC5B3bFrFL3y/X3LTZtGPKF0/+J6vKPSLVwpZ9je6qd4I1CA6dIb+lMZuSWu
         Gtlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348299; x=1798953099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=2CDDK612IMcxk5PLMoq0iIyZT+zTkJAHi+krvM3rjg7hLyaeqx8qadFODSXMNHxD1s
         cMHbx025acPwHgFzYgYcWCOElw50s/e3oCa27/AcSMcOh8gioL04Tn8+gYCrgaS9Kw7B
         8dhPW2J3ui2aRGkjhGpErpXgxhTYFnO2hM5qnvUtTkAgjL8eydEfhemo92PqdC5l0R82
         N4z0SpUgEOnZnJojrtzXZGmzrBptT6RBtI2n4qHw076t7e6MdsaxttNIlI1KSpQBuyk9
         Yznr46mQo2wWI6RBSRqR1UC0kbcTpdzdyjUrhgCkKLmJX/J0uyVotCr6K025cYcqQYQq
         dBtg==
X-Forwarded-Encrypted: i=1; AL+hErHj+BuWJzck50oNQ3tbOsun8ze7z/MIFxzPoydPdFWshV5puU/bI6WS0opefTq3bh8Z0JwRjA4EXXBboLYZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEdpTgV8kKYdOzFYvMKwNNZ4I24u0lvpQ6donstKj527/4cLzk0
	BVVs4pdkpIXe5nmUWz13AEmf2ICP7B032aLRcdMILBzDNyAvYm91a5fn7qUfyJqVQtUBLaxS3YG
	2Vx4gl66bSFMf5y7yp+dD1ZECZGOrQ/rBY0Xw5kMNtQrg9tZqgwjjNYkGcW7WgHDJQU8Q
X-Gm-Gg: AZFdTZfHt67qqXQCeibN0Tck+n2VF+pw8juikqBDbOM19lxVmNqMBgacRgkjKYSWTQX
	xyWvy7pn1iz8KuEMrGYuwN1uFm/p8GNmDTfVrj5eziwgp+kur3kp5+jp91uF5ZwsMtP/Nk4KsT+
	j6dyHs12zgfmbyPbRsBJsYCh4HdozuroPmTMJ3vWMomJztVFBvHqUWMFlUEZePUeGJddvIU+htz
	SrCnGXZvAB42YkhiQ+17tmrzLjKWiSmrsPHcggkyptxX3wwHANI/WPpqxRvN1tX46JiEj7R2xFI
	WDhQ6Ou38dcHsTOoVlfB0M2y8Se6d740OMIzI7Q3628uLtlyR0YpHHYvn1B7uBOYj82st80nNfj
	ax13Z0gIAdFZt2Atc9BYHHl1kl3zdWOCv6/E5WRjbSJmCbdrVQRwJEAGJLhweP1MyZ6OZNFuslx
	KGoBOPQ20Kv8jEZjI49t80O+DNObofo1tB9sGELvfS41VK9/XQcr/RCBevrd4r7nJOcp0Rm6ly
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009965785a.59.1798348299354;
        Sat, 26 Dec 2026 21:11:39 -0800 (PST)
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009964585a.59.1798348298974;
        Sat, 26 Dec 2026 21:11:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm56596361fa.7.2026.12.26.21.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:11:37 -0800 (PST)
Date: Sun, 27 Dec 2026 07:11:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <4hqantpgcnjsv6tptwn7vb32mcibtwzrk5mpcbmc66pimpbct6@loeiym25rd6c>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
 <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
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
In-Reply-To: <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 8PcxDmAVHBWPnYsy2eh7E2beZgReI4wx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX6m1o5aR20P8u
 Zy473wE53ofRqryr4gy6Qr0tXr7MI09UrBwprPDYKvsxrn2b1DL+4I0wgvDu5qFqQvN5ZXyln4r
 9LPorUfDg5eUjVVsx6WX7fhptPYSvr6qC8Ye/odp5cp3YZday0wP692aetSr+5fmo8JkA2hQKk5
 bjlAZDJnoxkWOGHKek+p8bka0IgT8Wlofsq/GSE1DPnvDOMzlVpaEiluyRGi8oPhi6OdSkfTWc2
 RrmNsrcmKir6599CoSDeM6pRwGWAjCWmn/JUBlgTdiC9uZgHy3MDEWHJ01XF9cpKll3eRfk67mt
 A6EybZO5/zQpp10S+tt14yNhzniBw7ZDf85F6bnw0k5RzytEw58vDSppCzTuQtXigIFM6CuP8OY
 8hcECm91Ctm28I6gH1Rcr1Zz+so960cknIhl1zQZUC+QlpqZpDglTmkVtb5O/cp5PneIW5DQrag
 pVcFoVPTQ2EpO9GzFUg==
X-Proofpoint-GUID: 8PcxDmAVHBWPnYsy2eh7E2beZgReI4wx
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b309e0c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=TL1GLHH55Wk3j6ugho0A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX8OijkleOaSR4
 x3ev0s0ZiRH/jftHAKaEXSpblCxYhVJCp1g+9olkAjCkjHh50QTWyydmpoyeNKovrg0IJrbJPXx
 xTvqTDVbyZm1wNWexFs5LCHNi4JnHeM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Fri, Dec 18, 2026 at 10:04:17AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> > from address bits 32-33, like the other DSPs, but unlike them it doesn't
> > strip those bits from the address it emits. The fastrpc driver maps the
> > session buffers below 4G and hands them to the DSP with the session ID
> > in bits 32 and up, so the SMMU looks them up at an address that has no
> > mapping, and every access from a translated SLPI session faults.
> > 
> > Give the domains of those streams an IOVA offset matching the bits the
> > SLPI leaves in place, and apply it whenever the page tables are used.
> > The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> > the addresses the SLPI actually emits.
> > 
> > SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> > the plain SMMU-500 data.
> > 
> > Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> Sashiko has some easy-to-fix comments
> 
> [...]
> 
> > +static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)
> 
> qcom_smmu_slpi_iova_offset, or something like that, maybe?

ack

> 
> 
> > +{
> > +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
> > +	u16 sid;
> > +
> > +	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
> > +		return 0;
> > +
> > +	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
> > +	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
> > +		return 0;
> 
> This may kaboom if someone wants to boot without Gunyah, the firmware
> SID ends in 0.. one way to fix that would be:

But with SID ending in 0 the shifted address would be equal to the
passed address.

> 
> if (sid > slpi_sid) && (sid & ~0x3 == slpi_sid)
> 
> but that reads like quite some spaghetti..
> 
> Konrad

-- 
With best wishes
Dmitry
