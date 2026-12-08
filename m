Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726461;
	b=0o5g4nZLKNHdIC45rEHSxV9aNrA309QI86EPrf7b50eJ0IpGmYaYG3ml6VwLxEL8RpPY
	 cZw1EgoetmWcI/Sm/wBfdQst3jK1pO0hNMBx94VI+Gcye6QK3RCC+2YmGxHm+zq0UG+9m
	 Y67k+KhczTJ1hBPqIf3iFtuRWaiftWjmw30JEBpkEPzbPo0JOCxhUI1fYlcIDYQ6sef9Y
	 /533tn3wHTGTJyedcKnq+AZRMmCwP6zNeahSt8Uj4K95iDUgWL6uKEpyJyvEe9su82Z7c
	 DaK0iZZ8KOZjgXUBJoJ9ZWSgKLFs9e+fiP3DdF30ZnYBFiDnYPcdSmsitJLtwdYjHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eYz8gORovNEbGaiZcdtS8D1cSIFArLRhRU0TxBpFt2Y=;
	b=4yGmfD0/rylPzra5tbhNxyMD41VwAN3K49fYRV7WM424wjsbh3uczlcjOgbN0a8G+MIU
	 1LxNz14ecp/TU+M4vCJrnJTU9zDM7QD6cdHn563DWx/Kw9fFER1LgiaXk6xHjyrWRpZpG
	 ZgnS/hbibKxKqdkNlgjaPz5QYlSqa6kspzCMuzSIRaWYN+bwAz0ygLyjuvFWwppzNBWha
	 WcbxZSAhdCf8Fo4NNvxeR/98rQ6mVCZciE259QFmyyy/wVGpKSmBu7bB8da4Gu8FYig8T
	 gn0G7GEuSFKs6uJd2MHSTqgFo86x9YRI9Nq0ppYppvJy2ImBTXCzMJnwdHFoqiv39nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZprKcMom;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DH3K8B3E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A6E606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZprKcMom;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DH3K8B3E
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86105o2547747
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:40:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eYz8gORovNEbGaiZcdtS8D1c
	SIFArLRhRU0TxBpFt2Y=; b=ZprKcMomYqdAOB6XFDCFJlXdl1LWIOEZ7tGdoix0
	ZiVb2gCzbzXrj9nqfXVduj+NEToqoWAh5QNJzW133VjESGPLbfqxJ/4ge8Jq0Czi
	cUuVaoqTslars0U3V9wl5DdXd6N5GrdU2yXv8uXDT3FnMADxMpfUdgkwsssjYeG2
	9EOXeWCYTR6MbHpHCcoXEPMQZXtBFPNhBfTf21RCK1ylwFI82PVFy7MLYIcBEDJm
	+oboovbgKS8zQyLCe1i3B/QVY+u+kDarEoxy6hRlGRjqpe9AE3xt41f1tVKt+h0L
	kii6BJpbEQNnn6f+bvD3K/tsp3VJ85Ir4J3CKhhu9gTUuQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3b8du-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:40:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so847527985a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726459; x=1797331259; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYz8gORovNEbGaiZcdtS8D1cSIFArLRhRU0TxBpFt2Y=;
        b=DH3K8B3EDpkt1grg1m09a9cTaO7BH4pRy5posKCoSVF2YZHr7QDetGq99emf4jjMeV
         pk/wzy2AhSrwhTFFlZ6c9TtOsIaCH8cC0M4vtJUqLU7e3ckD1Lnmy+roowBoJZczMIzn
         /sY+KejWd9GWA2Jr+2wKLA444wUc8fUEagOSToOsNXxIM4whZnYuP64W4c6HIlZToElb
         GhWhNoINivY7uhxcXGPzXO64IUut5tgw9leXPUCenKbsEbJ/19lYOFroS6J53vXi8ZmS
         /qpY/3eZIF1pDG5U6h9L9FmNMnS8bBgaDnKbJas4g94Oy+urCqBbxKUkSyB2/yy08PYL
         Ab+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726459; x=1797331259;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYz8gORovNEbGaiZcdtS8D1cSIFArLRhRU0TxBpFt2Y=;
        b=dcVvkewSwJG0g9S0XXbFZkSeUYWhnFOXPgFC5vn584FilSyd1ZcynILoY/zBaQ9Ju8
         yRWE+f6u8idjTxoIj8ZvOPsmm5RnkfMxTS35OB67LNs/VWTm0//x4/IC1PNWl7YX1AsV
         fRMX+b/RGt7Vlw40Dxa+fKMJ9MRiTkFeeKekYpmQWaleha6FuptXDoolMbfLsDXud+KL
         53wqO/HkYVWz8TkJDU1DhSCxVRLpwhScT6V7XnDVyWCmxWbj+u4n+L5k7yg+/9J+XQ2i
         X/ovcZj7U9m51UJWIAlmqlmZ6NUZVcdl5dAs5LMQTWRDlPxhe1MXKSA2+RQM52kksRpx
         wMjg==
X-Forwarded-Encrypted: i=1; AL+hErG+P5NrHEbpC6bU1RARQ8X1Vyz5wiMDWeHV4lZFVIBnKJztWzCs13qKKnvI/08Nca+XXRgBcUHUtSbPyns1@vger.kernel.org
X-Gm-Message-State: APuU4Z+bkmKbJjj/XndF+s1TNFmyMFPs+DW72hAbqkpMIdEBzUT43aEv
	01RYzVL+bFsPIAxUnOOnodfFxIDLOoxvBzrg7vFh+jY+GmzYW5kkA63qqxaJNefx9EeksF0nguo
	NHg3UinOl66elh/LlYqTu2noL52td8lTx3cOjauJt8bP3/PGBdWTW0dKu+4I96Y3yuifz
X-Gm-Gg: AZFdTZey97Wgyzrl0xnUQ3smeDuWV/hL0sPZLRAn9cy6QP9Kn77P1Rv23jQWSxPLsSa
	XK8RBeYnZUeJ89zKh6UMhPH4o8M2bJNAH14ldFl8m2tY490JrjEEDsSEQF2A0LdVQx0CO38YnK6
	EvPCvwWy7ODKf8iVWKRvTGixbtwgFE2bvUlv4ZsvOJjflYgcJ7st6wo58V96k1FfQEpUWWDyKfr
	2NASsvRPRp3MnEYKVeUgYwYdwMFLe3XwxnYcRdw4XlIihpay1fxAR9pavw69eijhOxnyimpVcgz
	fDRuKcKfw3meAaOxGOGdBxTid6sNRe6bGh7kA3c+7plL0uhWq5vxfu150iBtVgxu57dHYlfYPO4
	peFoA77E4fistU8mRcqE6olsQR164T5xIcPRRfdwBnB63igTa2aFKWz8BveTM
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr2054274385a.38.1796726458750;
        Tue, 08 Dec 2026 02:40:58 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:6c67:152d with SMTP id af79cd13be357-94a82de1052mr2054270685a.38.1796726458084;
        Tue, 08 Dec 2026 02:40:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c4d1bcsm63805745e9.11.2026.12.08.02.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:40:57 -0800 (PST)
Date: Tue, 8 Dec 2026 12:40:55 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8650-valve-deckard: set BOB2 as
 always-on
Message-ID: <mik6yfqr362dpgbvno6xglp4uehlyax5722c4azgvj4hdhcxqz@ukqnebg6yxmz>
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-2-4af33e89ea9e@linaro.org>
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
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-2-4af33e89ea9e@linaro.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXze9fQYi61WV+
 m7eyyTUDM5R6a7WMyOkchcbMLq7h9uave6rKR0LL9AxZpeENgv8TnbdbinjHnzI1cbAMLKjdpfP
 4Eq3IRgTu8C1eAM39IBcoFEaIgCFbpT4fFbuBsgeRiWkNfTYvU+mvuNb05dRHc2tOmuGNZ4pqiJ
 4lCKPxhwMd9O2jbWl+hVfBNR0uEE/P3vTmbONKIZXBSJrlOnfy+RhmbHHKUg7lALnSc0lz2Va3V
 zFyBdgNFyIL5KfGae+3z8MuV8P9jiNHRzdhyyimaohykrPOZCs2yeJRAeYJDZ4gtTIEZSoB621A
 rTSfXVgxWMR/k2Kg1qTpOQIwUhDe183XSBdxe8ho4IqPZDPZT/Kjd4OXFwSgauFCYGb3oWTYxX7
 ZHk8OYh73qHTah0Q+USRsN9tK2dRSmX/Ph0iWq9f150qdu4HYhrj057J1Zm52SfR/Lgt1DLpT1/
 zqXqPdxYoyXTeilnX/A==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17debb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=jaQrMDTVTzrF6laTFPAA:9 a=CjuIK1q_8ugA:10
 a=3Q3lADbaBCgA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: warl_nGgl9ynmfgDb63n538KrBYJlQQD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX8cDsvKs8IG5w
 76aSWmab4Cwmt/Z1JNNUWBJSgOCgwSTWgIACbBnD8pq3VLLTuesM4CoBOazLvUh4KDGzZ1/0F+o
 bGtMHipMyVborK9r2Lru/nnI/5HqEuw=
X-Proofpoint-GUID: warl_nGgl9ynmfgDb63n538KrBYJlQQD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On 26-11-25 12:54:07, Neil Armstrong wrote:
> The BOB2 regulator powers some always-on USB components, keep
> it always-on and expect it to be enabled on boot.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
