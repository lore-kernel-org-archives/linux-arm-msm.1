Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736179;
	b=eX4jRuNbU62x3jVPDm/jsXPV3h9uEmKGG1h+48PLXKbSBQ+UFz8gazwXqX4luHqaDG3p
	 tRCw+zv8asKirFsQhSeop+kPpIwZytj0FlyBCwnLUKftESkn1d3w6P9z4APDlJI1beFS8
	 6kpWFscIfMjvcv0XXDnrGBiwvqldiOBE1BAA8z2szjr2fPpRC4+IAxqQ+44O7DPRpCueb
	 II5kmplZ8aMV/hjSkd1T5xyW+UC75fGI/mZoma7H88WLKfPGCIUoNE5AAQFSQsud3HH5h
	 BlK2P0PdZ0KR5+MWo7Adw8Y9TN4L9kEbsiSUuPYyfeo9luPKB3Jhh4FXtxVOwdtPVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
	b=V0fNKqB9m1t/ygN2id92vwOsYziPb1sMZWVR610JkmaOVIlzZiQ37Dqv4ADNvws9xU10
	 HcCas9kM8ASghjFnlnC8N5z/P4kMl8MxApJTcdhcjzkAlkQ+MqUNTkRlENcI182pb5e9e
	 Gdq5vNpnzviOCJ30O4PbzDo3rluC/J7Z/SvtAxbZshIAcNppB3Yvo3MAUypbUkZoxGYAY
	 MbANm+X8G2u3J1Khhskjzuq50pAFPGyzP/R6jxoQ843NSy2ru5yvy6KxsX00gX2abrMaK
	 6hEjkVysvFbpbkabA8TJ87aC7cb//UjuRyMhggUU2G9V9+Cm9dYJ+y+Y2GMNczwLtPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPevgDy+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6C6606A684
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A6C6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPevgDy+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBE8A884807
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EbgNHpq8DfZ1U6lok5pcv1+G
	tMoiJDgmsNvhvlO1Uvc=; b=oFiYEzVQUgj4D/xEHnQ6dLughjbgZQgRNyP4hsh4
	KowzLLXUYnBmeGRf4lkmdvDc6AyzJNmfL2bpr81pMYKSIVLhAoRPRaC648svqqEU
	9wiovF6EA70REvhx+y4dTtbXGAKC5+KD7KCwe3ZruelfDjsMxKwopLXW54+cU4Ym
	Vg032LgQ80VdAART2uYqnbR2BTMTxpJCWCG90QbOfHrmWoE5rezr7B3xU43lqWSv
	a6STW/TdJeO0ihv6vyfPL+E9fF2zLO6wJBptN+f5SxMBqIkJBUA6GZsgUyb0762O
	F98yW6GM5WuWE1p7+tzrPCT5dx8lWbSuCMM9hMPuIQF4Wg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yh1gk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:22:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso886078a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736178; x=1797340978; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=DPevgDy+TYQIaFGez+s0SKijWsFmHbBTINxn5DRvRRDCmkwXTLPq0h/3DDksjLi79d
         7uSMQfpgQdrbcmVshkYIIPklidHWJOOihFjcjYed401JUe/BIS4zOE0gJja3/Blyx+x9
         r3mNx0Grq9ZOVnaseUCGXW8RA5A4SLZ8BgHwPvSVwsFcULkffTh5o5f1bFhgTCzyagPF
         Ebb7Sj9PeXtgoE7+Rw7g7G6pVSovBTm3A166gkgyyyahsyU5qMxIFEwwJdNSdKxBU3tX
         zRdQ5EqRk0ZcZWxMB7pDpAQFGkLQs+vUlGYE/xFikop5BDmTgbesWi0kGlpYhvraNnG8
         QopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736178; x=1797340978;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=pqTWc0HP8IXYhxzpqKb43BHzkBxLi7ICmtaG1oJ11zL9V+o8MhqEQhC166IQgca1wD
         PMUWQd0tMas0RY+UfWtDCoIcj/zs0MNN3m0gH13SkTW+RwGJPoD/R0dDmeCYudljs/CP
         8ysfkTHC+ROeBRSQQNitAWIVlYZYs5MG+QvXSzeqwgE+49lATWY/HfzZxA7GJSiz0mna
         xK7zt4EIMtVu/iJVew/ZoZi7I2/TKPhUGnLHqhgnrPofFHBbmJEC+vW3+zlffvYKKE4B
         wxe/vAvYAGDHW1sa9zFdhdoLbYk+HNPlCXZSojOiHcY4UE+gXN+N2DaB6wQTQg7hQyXq
         QpHg==
X-Forwarded-Encrypted: i=1; AL+hErH8qHdxxLQoJ31AyFSBaE1f9Vz3QCsfYcYCjvHR7O0I+L6U40C3FCHVUKUoALr4VoNhNAv63s08q3+y4Gt6@vger.kernel.org
X-Gm-Message-State: AB4q+uHxTnx4RrqFvrbqOi4moLHFlyrpK4orWQAYZJJWNWoLtsCBvf31
	DSJ8VCeeFEHmJ6N75PKI5952N3ag89BuZq5fkf2R0d/cnVakMRu9D7/RzrZo40fU8H7bxamumzz
	T9RYZDNdSbq96xV0/b8v7XG2rBiobFnfZwVjhfO2nzgCecSJP2Or1L52fdpplnfy+JwOK
X-Gm-Gg: AZFdTZfE1I8DSnRy0i6uG2OrVXn7Tx8peBC365SOdt0pv/KPWj2MpVkRldTBeUgydEt
	GMoGVboqQ5wyZ1Jh9dFiBG3Z3CWn8KVzLDuJzstPjMjLjaKyEc+S0mnTc+bzJEYRrMAyT9pPosv
	QFkxKf6e7sEbo+fGhEPePHZy4n3jzaxIDYirbs59cFOcfSqzghMvGFhHSxMZ+JSApP60BHe52lV
	MVOyO79LFrJfIr/vmPfSOXAJV1LqoBuqfa/pB+1YVF0hbNrLen4BGE4iXSNqtCiyNpOxrR4hGWI
	VJ90UjrGV0lAMRi4za8ugyFsVXuBpQsfH+J813t1fEVBErP5mOPkf0OyPb+/xfo0j8rWXgmaeQm
	3eZ0mMzTuZjUYthwi31Vb8ZaiAyOWuouSe9jvHHbwLRkNwnCPT/HC5XhrSYjIIRSOl1lqUy7n1h
	Oz8OwNBimvNODD2g==
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512103a91.11.1796736177564;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512072a91.11.1796736177013;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc846csm4315039a91.13.2026.12.08.05.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:22:56 -0800 (PST)
Date: Tue, 8 Dec 2026 21:22:50 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
Message-ID: <axgEqo0atUYV47mI@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
 <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
 <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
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
In-Reply-To: <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX4jjRGM8/whKi
 N+J0gBG/SkaIhJhwZvCsShzM3owQLZ18/wzZpFnqmBvqte7uDgVZzsTireguAyvjqNvXTOrbBf1
 TqDxuClpNycum38naJE+Yk2xDYerpeqX3S6Lvp0QDisYaorGiSvuv/n6sOSn9R6yYp2e2ebIyUF
 GuHGMaZ+bwVvdonIwx9e5Su8yIDMWX5BuQAphokKoo4b2C3yab6RGUmS/ISbSc/KvBeSrB8T4r/
 e+fP5d+pbqzoZUYmOKVUTqPmKhi/h2y80j58iLEKXYl1TuRZbD5iBxKzAG0+07zlvGeJYFr5tFm
 i3zUXNb3ehU3SQPBICzsLHP8ayKMflPjCd7uJntzseA7VMJVPIvmulMunsNdhMEb7MuC3Y7dbOQ
 1OHs0tQ3mln1ZhdwINHHyMZTFTRS01qlU/MQo65MadF3em1nKrW/tS6r3VQEdT1tjweLM0EN/h9
 euKi6bSc5SxAavnjGgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX9x+LQ0E2CO9U
 elz/Rl5RskRunMt31VFTuNJD+U6LtTtyhtRC3MpDTpVzPuAXlxdPnx8rASgGSEDK+X+pUPDb3FX
 IyRwM9aSB10bCBseq8L6NLl4kMO7vLk=
X-Proofpoint-GUID: mRpEY92r5PYXUd8H2CuPK6QP3HsPXhkA
X-Proofpoint-ORIG-GUID: mRpEY92r5PYXUd8H2CuPK6QP3HsPXhkA
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b1804b2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=M4rgeyPDLdse441410cA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Mon, Dec 07, 2026 at 04:35:13PM +0530, Anurag Pateriya wrote:
> On 12/7/2026 4:14 PM, Konrad Dybcio wrote:
> > On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> > > ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> > > Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> > > describe the firmware streams of these remote processors as well, just
> > > like the ADSP, CDSPs and SoCCP already covered by the overlay.
> > > 
> > > Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> > > apps_smmu_0.
> > > 
> > > Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> > > ---
> > 
> > Why is patch 2 a fix to patch 1???
> > 
> > Konrad
> 
> Patch 2 isn't a fix to patch 1.
> Patch 1 had already received Reviewed-By.
> Since the adsp1 and adsp2 is enabled now,
> I added those as a seperate patch instead modifying the earlier one.

I would suggest to take a different approach, adding an el2.dtso that
can be applied today, i.e. enabling ADSP0 and CDSPs only. We would like
to get a linux-next kernel/dtb that can boot Nord with open boot stack
right away, instead of blocking el2.dtso on something we are uncertain
when will be accepted.

Shawn
