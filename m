Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148960;
	b=Gc6ITL59R7tZwgu8ZV7hNgUWQ/OeTIUWCrkb71BN5z0TKXOn+c3f7Z/aI8K0uXq6/xvF
	 cwypGEw9tbQzZDaFZ56YoUCca8qGOmMop2VFriXiPGbeD9MerufL537Zy4z2ei+lfm7Jf
	 Pn4aYKeNTbApOqCAemwU94kDLNCWVVvvHrAE5yanXNx9R1rjSEH/I0waurr+gRMaKXBea
	 FSwA7E9YYIwHJHf07xxy6icLC9Dp+LXFOA+v/IY4JldGip80iAD6M8ljTxNjEEvqgdREZ
	 AYN0ySrMeg9MP7XUrrXEJ5ULBXyn4FsQ7HBDFhOkjBClCyoKM02MoeGzpggWI/PWlWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
	b=SaxnFAo0TfMjUzjjWZBQzYUAcUQQaAjt/dezHG12UcYQatFETJwXeuHW4ggiliYrc1Ez
	 IWo33ba8iCcbSuP45qdHL9UKSahzubcjNglhLgzkHAYjrXujTNQ3NaSfO4H4yXLOBvk3C
	 ISZAhnicPM8TUwGmb1X7Mnz9VD6hIZONQFV8UDKLpL+AqntYONml/S7ZhW+arYgk+hOLv
	 9grJmLo1KTh/FPCnboJp4tVYZapgqrzwgkZburbcv99AsQS+hJ7/JbdnzUVG5Sv13X99r
	 izYBnsoq90E+G4YiwG63/8RJacaNziFI994SEePtR+e4ii6bMobJ+rX0Ts7rzGiS15w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HMfCN5k7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8P9A2Xn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069AB606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 069AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HMfCN5k7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8P9A2Xn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaaCg2773758
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 08:02:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5Nh/ZsovaoWTR5RCJagjQe2l
	QHerCdUmMJp8UWbcqsA=; b=HMfCN5k7p8OVOAI1fCg4nNB7oO1Ysg+N7KEt8tH4
	Cfv9vf0ZwDAXSyIDWP6mYx0+st3u+pglQzZWka6sF6+bILSd/1mIElxDlrNHOLaP
	O+XtSot5XpTL2aS/WhYXWTWJBgyAnlZagBhXVtzIhcu7m4iLJ30wrAiSy76KoLgY
	4Ro6vcmQ6UO1xRaRKImyXsUZM9szTKruZGV1JG8QMfEsFqYqPRgmPseZo2Ys3icx
	fVbq4wOnA8c4Hajlafd9aoyW+MQT9LIKmScDReBM7Fijtpg8DntxazYxQjkCBhnS
	V1CuX6ZtRQnbS+nxhUZvOAlY8A2wbOidrRTnSGfcXGiWiQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqt8n3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 08:02:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3691966eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 00:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148958; x=1797753758; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
        b=Y8P9A2XntrBp/fWAQbDiWXLDsew7fKszhqwX/nMJ/9JZ6pGtb2w8jJKr6vWSU0avcV
         cAghYqtCxg0sQlRXK/+AQHG8/dGEwK1oYPn2PUQfx66YH1AffOJhj+bqhdpVe6P/octD
         STZbnt5T64Fjh7pwQXlBYaQE8liZpsR5TEgSFMDFlGTG50E/9zkB6CNKeIkecJMjwgtl
         2ul0bP101+/4mUWU3dBht0cKzQ442747Z23/gItG+n9a7s0cRRqVpaomSyS2SyuDwT7O
         Ed75iHuH0KoFvqLx9ipWdxCxzHnn9Ob9XGTI80zg4Bp/95GdaTVEtQDaFvTaEiCbSwE6
         eV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148958; x=1797753758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Nh/ZsovaoWTR5RCJagjQe2lQHerCdUmMJp8UWbcqsA=;
        b=s0BwOLA57lscFiov6cE5jwnNBn1Lv0DbFX2WBie/Pj4keRDi2oPJUZcNJ2HqdVb1fA
         BvhH0f5122OaR6AskQKlKsd9GwAcdcyp6RoMzpybud+T4T1lfOkSq7Hp2Fxnmuxf3y7V
         9n/elm3OeL2ajT3UNxwTCbq/YGcC74YTN4F+1XQVgRuRF6xdl1CXgYvQtqNkalwAAbzs
         abdkuoel73xsovNIEtIGWo3iJUXLuIkkZWjIS48dFwmVVZXW4+60dxSIiuMuAUVPAkEU
         jZrM8hNA+uqNcLltq2QRJynuE2PUR36BPKBnIIf6XqcdpmkIixjU2LVeDi4mDTEr940V
         7Mjw==
X-Forwarded-Encrypted: i=1; AL+hErH7SbwWrxDsCoXZYy+iIj5BtQ7kcYg5zDla7Iy8cNwESkxIWwpaqFnp6Kh1tCxCqfytaUpY8kNNJGfcUVRm@vger.kernel.org
X-Gm-Message-State: AB4q+uEkYPBZkwRjC8GBLPb1oqvdRqMa4zzG70o0YoMfEKgMNgrKF9ue
	CfS1WWvWJztD00gl0H+tOA/AiFM+c8pKkx7oEH27buwgSe8Inn+RJUTKM4uZMMDq8qL8c1TLBm7
	NfjLMhvSEOY07PqNQfL3wfSJMkxxiB1BmEzedqLBxkX7GENTr0qgyZIHlLntOq/lsY3D7
X-Gm-Gg: AZFdTZfD/9bbK1OUF506mKxY3ZvjiPG235cNF4LF/X5QbYS25Pppzxa9GaFddg+aVle
	k8cMB2Lqrn9OrKkiX1R6ySgogYmfCmJWUVkh9/oVzHX8TKM2nIMysYkNOXqlsj6rIKQ/tKTSDmK
	deRU6RCr2aMtv0idRfn18n14Dp0v6d6iHTl/qiWANXSpnITX4cnthNgNyoO+3NtL13Ssx8rYX40
	4YuT/ZuEEW9GDESLRI6zVntZPweB2hfurbLF8lXjSiPAcjOYGK64lNRvD/7YkN5OLqGBHLDuSkW
	zxNcG/TYhTGZ1bfLojJb6CUflx0tNaOxEbKlazy2jQz5BfPl2ljZoubyW8+cACtl1gIkBDhh7Zu
	3xAS93OU+fXZuY1HFEgJy8uDATvevFNIy6gH1ItvzsUaYQFlyZGeRsT8O9+BcqfibH96wwWzKzo
	1aoVozBacRIhHuSW9g9FaNll5Zow==
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr4552995eec.33.1797148958407;
        Sun, 13 Dec 2026 00:02:38 -0800 (PST)
X-Received: by 2002:a05:7301:fa08:b0:387:7179:2219 with SMTP id 5a478bee46e88-389f645e2e7mr4552943eec.33.1797148957522;
        Sun, 13 Dec 2026 00:02:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm15093665eec.12.2026.12.13.00.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:02:37 -0800 (PST)
Date: Sun, 13 Dec 2026 16:02:31 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for
 ADSP1/2
Message-ID: <ax5RFxPRl2zOBMwU@QCOM-aGQu4IUr3Y>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
 <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
 <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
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
In-Reply-To: <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
X-Proofpoint-GUID: 7jwfz8cCnn2clszJjJKHdD6JBqLH3p0a
X-Proofpoint-ORIG-GUID: 7jwfz8cCnn2clszJjJKHdD6JBqLH3p0a
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1e511f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=20iNWRH9a0QWq2ZyCyQA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX7I/rtCXc2VuW
 5qINKSYs+Xeg0X2+AhD9hGGgky3UP1LNb0mLq3RaujJR53zVBVOH8ooWqd5WyzvRDqMLIS87MdH
 040d1/3UJ73xkUvxDlL+E4O38Ybs9e8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX4IGg+ZhHfgqP
 1PcssHQrPrLb+uiuNZe3yVz3woBN0phzXBj0Em7zLmiZpnZDz+m1VbB/Wk/arqCM6NLtUqD+hYh
 dNxLVMr1+3ZARVsXKXdYUW5X9SOdMNOtUEIVUd0q07+ZkMw4YPn6gFRHlN6FTx4S9kFmjanCevs
 ji3vgVy9pXJudYxfYsNERRfqZIJ4VMO0RLd3vAJShEHtBZ0JbvKA7Oa6YjgAEEK00TZIP51ekUj
 K7cUw7Shc3GEEYusoVi+JyCzYvGON26TDj4hewx/mqqfLEumIIBTIiASRamHpeQcwNjLl+QhfYi
 wFfLalI1wtVejFtvlwhmPCKSAc67zxnHKBj+c/iTveRNPVXujOpA373YJHBseRhhFX34lngK8NY
 1HeykdmrCRbZ0xjoEZ/ualIZvk2SqKQpSaBbrJ1ybYiGibtNtPIsqAEdGvjsfJ6MVIaTuRCbQ6r
 qkAeqL4UXPY2/AsI/Dw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

On Tue, Dec 01, 2026 at 03:34:01PM +0530, Ekansh Gupta wrote:
> On 01-12-2026 14:47, Shawn Guo wrote:
> > +			glink-edge {
> > +				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
> > +							      IPCC_MPROC_SIGNAL_GLINK_QMP
> > +							      IRQ_TYPE_EDGE_RISING>;
> > +				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
> > +						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
> > +				qcom,remote-pid = <66>;
> > +				label = "adsp1";
> > +
> > +				fastrpc {
> > +					compatible = "qcom,nord-fastrpc",
> > +						     "qcom,kaanapali-fastrpc";
> > +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> > +					label = "adsp1";
> > +					#address-cells = <1>;
> > +					#size-cells = <0>;
> > +
> > +					compute-cb@11 {
> compute-cb@b also keep reg as hex

Thanks for pointing it out, Ekansh!

It was copied over from existing code. I just sent a series [1]
to clean/fix them.

Shawn

[1] https://lore.kernel.org/all/20261213075441.37369-1-shengchao.guo@oss.qualcomm.com/

> > +						compatible = "qcom,fastrpc-compute-cb";
> > +						reg = <11>;
> > +						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
> > +							 <&apps_smmu_0 0x0a4b 0x0040>,
> > +							 <&apps_smmu_0 0x0a6b 0x0000>,
> > +							 <&apps_smmu_0 0x0a8b 0x0000>;
> > +						dma-coherent;
> > +					};
