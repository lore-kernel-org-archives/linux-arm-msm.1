Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325706;
	b=POKYUt983rKtBmh8BohPYy94LzCJ052lIac/de0hyCED/gKAUgcjalHOUg4ay284ZFLc
	 dRxn9VMzU+vouHZcmwBrN8seFpBRJeCwjP/xRxjnmEyjMfkclvRYEHbIOzHcDXkpY2syN
	 uLxkJmVWssA3Xof9NcjR3tcETvI5Q+PvKghuYYGzCm2nalyvoFZU1sreZmEhFwsGLOaAk
	 Kq7fu2CC6N8AKJA5A50JrD1mxJPA2peqQsuEP71aa3zlUSsYyQbkK6tlYLdrtnIqvZ7tl
	 vJobggSuAxC6cohBaCKTEk7d1YtGNS2VZQno8tqCXWIuZqHsygqOHZAXJ1JxSbhabdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=;
	b=Gmy4bwXD82FJSa6Z6F8eFQwAPQamfNRHfkXuQH/Ey4HVcDbvDIhS/tcsDL1omaZC7zex
	 2X73y2CgnjQ/NV4TETBdrxqCFUc+1GpvivOoLvq7K4WnwU2kBbQ9N3eAD+lzUUfW8+CTP
	 PiRayknejXkQka86RjwEkY2IR+tLeANsQuD8ZHX4nNeH+WRks4Gxo27xcB+UZar1akNdE
	 ZLMwZ7YI1XxIvF2qpUdz+yudpbkWWAMApGVpeIhYie60I+Z3qaxEQNEKVuz5/aGSZ4o3R
	 ytRjyxLltrZFTmGaBdhYvRIWVhlYQhQGZQQDhVq5NTPzakDDo3VIY+WeWthNGs6eLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wj0Tmzmp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXVRbmJ1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB780606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB780606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wj0Tmzmp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXVRbmJ1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF95EOm2762996
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=; b=Wj0Tmzmpm9UcvnRb
	4G5BasxtHKWwktoTORKNSRLNl91vIZ+ZuHkbQj4Gq7P+ure1UL9Ec/esBQDaUEPK
	9meKG+KGNeUrfi5q2ryGn42YT+5mCPrHjjfLMrmFUW0J6pNWlQRo7Ysqzs04lmNn
	fa//wzqG27yjPgCWPHz3XvTtueilq5q18kjqfkg0x2q2Ruty04R1q+0oJNTj8e2D
	HUfXgpoIJ6TU5GDDmuOUft/0pVa9iJCeBOEASrewYj8/TTPHAn7L2QBy+IYs0I6Y
	6L1pfnYKltsP1LpvFY/R9ikSIURLgyyaAuxQ5c4kegfS4ZUeF2ym2qdie0W5QPcN
	fA1Adw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sabrj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:08:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602cdecf95so523021cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797325704; x=1797930504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=;
        b=aXVRbmJ1ZBqGeLtbZrj42QqMlC9te9t348Ay1IAPEkm0RhP2xquvld/OUAWSXHIw+K
         /8ZhkKnVkpaHYonLBrpH/coTxHNxpVAlDHxYK2nBxcaR/83xpXVoQBLeNVmNaJHrr57K
         AJMNCoaJVdYsFVP+T1F8YyUF8NKp/IFLlRrVLNMQXgqcTg+i7SrLUsyiqE6tXbqnnnvg
         H+zJYV1NMxH+W6YryNyWKpRQ7DDuL30Na8eEUtHyJH8RzkhJbar3X3P9k7fVWNxk2PWF
         sEcw06pgTykYTsnl+I+QEMY73+p7ey6atskMIqSzGQwmxcrX+sCxznAL9c9lq2dNegUt
         Clsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325704; x=1797930504;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU1nwjsS5Uj180/wKNxK0MFwmm5nng78xef0PTBgJOg=;
        b=megAXUIgQizKc5v0jDQC+fwannGnJjGLqNbwr9Ms5EFeO0Z4jy66hK87elL82X2kNC
         tDmJRWl+BDrNlJrb0bRmAQSYNCL8d+RrrG/GY0chLAk573oEgKaCY4HEHNsLUDC6MF3U
         wJA/gNgZG54E+AtuRqPZp/9LJ2csMYMuhwDtiIPGJG7KhufdNgMezOzT4gqy5BQncULq
         qZ5HHcoeEY1dpZHjXM5+vm9OBUilv4QS3KeczjRKp9wgrwACGZr6w46N2PpVQ2xAOcpu
         gc4tjDLIOcoQ73JNOJxEpZvFcitg45yLEt+ss+dO7tOFFIS0REQaoEWybnW6DdsYQG9w
         Vp4Q==
X-Gm-Message-State: APuU4Z8WM/Fc4gklhKIr0RPCPdLYMfmNQKlU6O0hYq0HBHaqV2+beqB9
	rcogZQ4YWusI43H1RcJXy2xJGg8XjjuNabl906i3n4PsahuS4+yo/M4x9USyqNG8a19Wj1fpYwh
	vHSYfSUIwvVBuLCeGqo4VxlWi9jahrIY4GmNooii0s58co0evk1/xGTJ116/mFlpFsvbd
X-Gm-Gg: AZFdTZeE+TkrvC3xNmIvaD9JqN8hI1STdJ9i5kskQHOZ7fyS1kO+J+cWPgNNGp5g9gC
	oW/yeur0NdMG88wUfNwFeMPAIWSUp/NdHjPUdiN/f2NO425bhUtlsKF/xXtyMONkgfRI1Z/ywHa
	vRanPpKgMncPKQvVkLb7CcZovEX2fRUxgDFQ2icQlEmCLqua7a4ihQKtltbzCARmfWOK81MAM1v
	32uMnbtX8MERfDbWOUXv/P3mLXs8MVadTMZ8nMGbPxoRocbk+awLsOi+7HU0XdQSv8QKBxZXTQE
	++fOneULwOZgyKZHFgeMa+asOVd/rESD598JI5Ado/e7Y9BdZIxqEN3+1ZUsaTlToK5Nb1KKPdd
	h6wjX2hmDJCAw4pxFMcsNZ8OUIBuwpLCJi/teJ0I4XtT1ICfr7qI+aMPz0Rft1SgD4RMX0Pg=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28139771cf.4.1797325704070;
        Tue, 15 Dec 2026 01:08:24 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28139281cf.4.1797325703499;
        Tue, 15 Dec 2026 01:08:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e90sm36237966b.5.2026.12.15.01.08.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:08:22 -0800 (PST)
Message-ID: <ce22b88e-f970-4022-8e69-57aab0c7ed83@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:21 +0100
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
Subject: Re: [PATCH v4] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXyk/GCWX00FL5
 U4Q41oPoMVGGppVySBzUwFnaj0vJdlHXP/fbnB7OlKUuWXotlkwhWxAndYHEJBcCaXLvIlXT9Lh
 xMWT0dqeeIaXjDut0J67B9IAXFGIClQ=
X-Proofpoint-GUID: V0OwiqlNf1DMfOu8pxjZ_xuw5aZkdgOb
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b210388 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pmQWqjJ-Ey6UHU1DFZoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: V0OwiqlNf1DMfOu8pxjZ_xuw5aZkdgOb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX1lhrRqip1Rkr
 QQayOfeU1GgNNKewt/Jgw9K5zLMpmHLalNN4dSRG1Xi4lB2JDRAYwZLPOEGAsDOC7WhxFhxYUpp
 z7lEUNeypqZOgspQPUEM1Nj/sobP4a01MGSEQyLJjj2U5ndBl9dJmFPLrmSkygMH1PeYZeuNzRH
 R0ku5qmSA2+WWAVD+iiENPGiw+1PoCvNtKTeNR7FoVZMq2XMZDxX4YEvl0ZAAzNNJQ6FV5NPheI
 EIl1gwf6kUjo0AMwcxm1haYaasm+FjZn04irWfDa7ug1ZnDkxBScIoNnT4ktBGwmwS/sISzjTeO
 7G3QHOZOnFqC+UT4NSnk9Kt2qJJnF0CHEpw6vXOiJg8myBzP9jpaB6Ibmbo43Z8/XUCEr45xwgk
 iPj6R/oEgjfkJrT8+TxeyG5nuqTEnvycBG/9hJr7wvRapZ8qc1v/9mquS65DtiN4sWehpdQh50r
 F5knB/WLVxoQbIhU3vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/10/26 1:45 PM, Anurag Pateriya wrote:
> For relocatable Qualcomm firmware images, the loader places the image at
> a runtime physical address that may differ from the ELF-linked base.
> Coredump segments are registered using ELF-linked addresses, which the
> coredump framework writes verbatim into the output ELF's p_paddr and
> p_vaddr fields.

[...]


> -	offset = da - adsp->mem_reloc;
> +	offset = da - adsp->mem_phys;

Sashiko suggests we can now get rid of (dtb_)mem_reloc altogether

Konrad
