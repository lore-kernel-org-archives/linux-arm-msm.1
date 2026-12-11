Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993953;
	b=uc6Xo8afhpFhXDunbxh5uF3qFHV0lryvBTSXUWqgzSzh72Km3Q616dcsXNZIAwQ6oMOz
	 krlhFi+tVEaxNDv3AwgTK/v1Bttx6iG3PAlkPmbOf1hjXNpqxEK+bu8LgQFIKK+leZxHd
	 KPDZmNaOoQC6C1hRuoycPNThz7Syn6B64Bv3kDRvFM7ceR3a5DBIqVb6buWhYejkE9AIZ
	 j8GaBw87gHQ6RF9uM3Snu7ETtnDyXEHK45CcUNy/WFPc9UwfSk73Xs+SOccZFxQI7WOnZ
	 qKDqqlI7gbyCNYSPIqDpGDTjdAlVyuukx1Ak8Da3cQ5wAEK11ZvfZe/Sd+fdGm/13sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Bss7ABAhFY5fSHuTfpxm6Binf6RGhB0Qw7uCL/5XU60=;
	b=XdaNmPFY4dbBM+qXuUkVPiefDjBBH5wsnpaXVrR1zqMl8GmLHKcpw4zqozD5dtDlbfxj
	 yGWFkNhgmgGkfxWhlWLPH4SOimj3pMtFv6gAplOzM4aQujzTwen36WNcekcqdhiG7eSC/
	 jaJ3cg4V0HXjDRcLIkC7kLWgXVQFcBh9d3fKFeGYh4M7bWCtkBa5DuLy9k7/bD29afkMU
	 Xj2pme/ZTAXX0WKGnx1Kt4z65Cc98NQZVHM5+nhxrlZup7TnttV+qjBbc+tuMfELX6ycy
	 3zoVBdjH8bAjh6R01H5zIfeHlJ6VAMNVifJ+lLGspIDAIbMQnayXURpV63UHEb5DNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UdGK3mxD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QfHUKPfm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD241606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD241606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UdGK3mxD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QfHUKPfm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7h7130775
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:59:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Bss7ABAhFY5fSHuTfpxm6Bin
	f6RGhB0Qw7uCL/5XU60=; b=UdGK3mxDt3pCGfkoQ7vp/vXc3GvM8aj8IHSzhWY6
	RTHtGTLoQkFUGdV8RmUjAH0bxqIhgUTEIUCbkXsprZ1H2yk3hgTnnjk9dnuEnW9d
	dWreYRGX2/MQg0RCWVz6uva4AUdZwlx1Mti8Fed7u9nogWvoDrF7PSV/r6NqlGhN
	xw2m/kAVRh/Y2G0bTVcX2XH2AMn7u1d4eOOEgcaNSt3QqTOhoBdPmJdDrz6Y0G53
	jIaNrUmV6PGNMtXjei0yGvvfv/7CyizkJZGdRODLIGHmEVDDDzs5KHBQ4D8BBSMk
	xTjCXbUJ5o+YrB90EV9ZDVozusibyvPAptBuof7TPcL6CA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hayb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:59:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so17441721cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993951; x=1797598751; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bss7ABAhFY5fSHuTfpxm6Binf6RGhB0Qw7uCL/5XU60=;
        b=QfHUKPfmqwu8ERgaas92f0khpfvUP4OnjerYn89HTU+MrxduyCV/8BT7VBPiyjk0Fw
         QhRq9rxZJE4Zs6UEuE3H01wRqKzFcWqHcJLUdDzjQYXWwPFroC9LkO6H6RE5KHIGUoOV
         rMmxDZhtKkbOn+YI6NfNI18P7EwbMf/mcoaNyHgLlSEHvfgfFZ0W6r1d89H4TAyifaY4
         x8OGvs+zU+xuoK+wrYoSrgK/hq1BPFlUl1r0waotqRwp+TqmImlyjA3aixpuJky7KrPX
         kyFku0ijLLet139XhqJyy+Kg/BJ0d7U2NvEl4/PueOR7jZbMXQyko3Qg8Lka7ltn02as
         mdXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993951; x=1797598751;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bss7ABAhFY5fSHuTfpxm6Binf6RGhB0Qw7uCL/5XU60=;
        b=tPQVc9HrfOPcNCjJaYOHPorH98jVsXSN3eY2ElkBgOoRS7VqnS1NrTPXmTLVUtljOq
         wSsh7cjXSqfavxFL8/l/tsoY9rs15fdU8VqFqab/GpUBQqecu7UHpHelT/DRjjcPgc9W
         MIKnAjkcLmUXQr1P46hpHYSm8a9g5NduyCX/0PCJkRU5Zdt/b/uuJo3BIEjgkmI4rWAL
         zgoMKRltxOgQacybUije5TM3jKNw/7K31RQEuV64dw2YdSlGUS8Frxq82yePAM1JYglW
         Wh4B91+qo391zb2QVyeBq/ELBowHZXMU222TUUjscCafEDXHIF1LTDebLtrxjKa+mCAw
         h8XA==
X-Forwarded-Encrypted: i=1; AL+hErG8IMgFn6zBy8ryhKC0DDyeyIHQuaTPlHgmC/q59q7iKciNZD5vUkkxgc5LPdgF5T1EHkAmvkviOdHQ8Qv9@vger.kernel.org
X-Gm-Message-State: APuU4Z+a3hiRV4YBzdIQrwu9eEKLparj68Wcimx9k5eupRpuHb6HxuzH
	O+8Lin5GvnHpDQAUr4ag1rHbMizJRzJiM3gD88OLHYokgm3K8mtBp89aUyzJrD9WBs2QHDblSJq
	emMSCsbhnhqd/brYYA86Meb/FcL7vsfuxyVRA+26Zh6GTXvBpAm4PP1WzFTNT114qDxSv
X-Gm-Gg: AZFdTZdqkCkukMHM3SqA+eAzHLF3G/gVXjP/lpATU/05g075Ag/FJ9CGgBxne6g4aMU
	8RmyTwK5IxEp9uccPuOHjxFr/gtZmJH97yUZg/noWecnk7UVTKwd0ljMGofLFS1BlPkiYrh2RSr
	ZEN9IoUUhnpzF0ZsFIljkYfVB6Hj+F8A+HYo1uPBH4ss5HOV8L3ROWvS4htJEG344QnnTwmyjFZ
	DgS5+kT0QQhzoVrmuVuVQo+uodiLGRLBm/GIzUr6XpgeqsNOH0vymhr6DiD6puVO9XuelqtOA8u
	pRMAHTpjAIsIb2NiS9vEHvi33EP2lsv4KeGUEGFAZmTKBwYaKV459U6hFPPX1m2MKsC6r/nzHDS
	Wr8E54RvY/WbwUrJJBKNlD/Za2L2TPYXQaWFmOezmLS3tJi9B5x4+Hol27x0E+y0yLlUKQrQLzw
	==
X-Received: by 2002:a05:622a:44f:b0:53e:35dc:9bcb with SMTP id d75a77b69052e-55e990ed33amr43528171cf.61.1796993950880;
        Fri, 11 Dec 2026 04:59:10 -0800 (PST)
X-Received: by 2002:a05:622a:44f:b0:53e:35dc:9bcb with SMTP id d75a77b69052e-55e990ed33amr43527741cf.61.1796993950246;
        Fri, 11 Dec 2026 04:59:10 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm42950875e9.0.2026.12.11.04.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:59:09 -0800 (PST)
Date: Fri, 11 Dec 2026 14:59:08 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andersson@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, ansuelsmth@gmail.com,
        quic_srichara@quicinc.com, abelvesa@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        konrad.dybcio@oss.qualcomm.com
Subject: Re: [PATCH v2 1/2] clk: qcom: kpss-xcc: Fix potential use-after-free
 on unbind
Message-ID: <lska3jswq5gwdlvuebujwhlbvozms4y4xqtweg5ejwgo4ktcpt@vfcezg6h27h4>
References: <20261210130842.210774-1-liguangshuo@mail.sdu.edu.cn>
 <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210130842.210774-2-liguangshuo@mail.sdu.edu.cn>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX72LKDX5t8geZ
 25Bg4wxLJXLB6t2gmtoAtuMjiaMfaiAtmzmIM3QdknldC3xivOkRqoVr9+zERgReqazSi57Kmgd
 emZyFi2y6CLcZBz1eKmgJQhkp9Hc7BWlS/mxN1ZuGMDJ3+WTJ6SI5iOIZsSI1a+4XcSJPR1BWJL
 1gxdc1YnXU7Yb/bCdLBjYA0xwiBSqIuaNIlnQS7TLfGrj07ix7C/X/HaUeZreEqKblULcep1Vkj
 TQ6PbK9fJnWo/ZHt9UnW32xj70iESlD2i2Hxi5nkfiJw47CXPDdtMpXF63DucrSg43mFcUkrBVy
 JZUWXwBKC2J2bn2kO/7jb7366YlVzQEMqjxzkHLTOH+SNhpVb3ckkyQSNIDDpf5l23DY9lJZH0f
 fWr27acFhcschL2dxxz8s3GYgmWXTXKLhYirWF2WDGiDBIwUOmXC9GRGfj/AddYaXQkU4qIezYx
 lQ8WF6T7C+cTJCwbkMQ==
X-Proofpoint-ORIG-GUID: sjfOT8KTyXEBrmRgCzvqCmm7nFc9DCC_
X-Proofpoint-GUID: sjfOT8KTyXEBrmRgCzvqCmm7nFc9DCC_
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bf3a0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Majv_eK08wIjgzjlVJMA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX99+LFDHYofJ6
 09cJLrvXWYkP+eScbRQVG7IU/r6uUC3L0xKCcXK4jGeb5JJgW3oYp7WjzYrtw9kY6pvhIhHBXnX
 6hPq/Gy0SeS6NVWG7SLpUd1paaANy8w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051

On 26-12-10 21:08:41, Guangshuo Li wrote:
> The OF clock provider remains registered after devres releases the mux
> clock. A later lookup can return the freed clk_hw.
> 
> Use devm_of_clk_add_hw_provider() to remove the provider before
> unregistering the mux.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 09be1a39e685 ("clk: qcom: kpss-xcc: register it as clk provider")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
