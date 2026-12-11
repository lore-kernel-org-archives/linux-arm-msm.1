Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985118;
	b=U1y/wuRchsDgopT5sdNmi9qSGoZHmVLfbE0o4gRysakTci3o2VzgeqkJzHrLHi3yFQ5x
	 GNIdGFZhTBPYdSMP2Rz6AfmhAI54Oen6L8BX5uugC4O5/9iUlHLXNI2KNTOdsKrh0Nzxp
	 Zxgoh5iRkJBzVZsqxzqVQoWzFW+NlqY7drtO0jIr9AHaxeFCqyrL4ykyptmLfOKDsDplm
	 nWwMJqeSRfe0jxkT9h2FAlusCxPqhgCbWFdFE2KRhoUfeTfPTPKjeMHPtfbAOOGpPmBiG
	 tZtGbRpy8h4nfKDPBMWlEyaiC2fMPN38fe2vPAkpfzfmXI07Zdt8tsmghgpJbp9xseg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
	b=5AnTImBt0rvXxIG8wQc5sdIay8EKIeJO73jF4zKX7mYtlj1Olq0cRTbtGsIsIleNnKRj
	 P+4C92udRxlfV6lAtXaS68fWH6/5KvWB/FGYNNr4GAn9OXpj//lH2cjdMMQBX4hOxi8kV
	 fTplA1UvZKNWxH2oGVnoifcGDbEpIfUN1Ib1dPA7CH2leEoFhuxYD92W9OTgrABz+m1Df
	 /YtZDzGHkpUiehQm2fMXJb3Zy8u66S9iG7eXU+JcGNNapD2n0YYIBAR34ahJ2Ab6ZGuYx
	 lkI+uh//MZLtcxznXOVqkVQRE5bSiHW3fm0SKedHXt8DeVlFTR2Z07jRR4erJvMWghA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0666606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0666606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qEGO3115273
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=; b=BE7r+ZSgfGQF/6gf
	nQ3XH0DdopR3KEDeG1BJQlh/OBuSE/ZIvhub/hCDU51+amBjsz5lSNwBBv8b/fCp
	vqlKAMYU0i/T20Ke3Q7OxHTpUVchJtv39oHr03N/Rsx/rF4QMq+lbDPWmbzE2esE
	7LRoNbdSAgfCrtmQlbXDkWLe6Qaf1xxtb27cSJIkZbAbNZknAVzKndOW+KijFok3
	NpjhwaanLjHiIv8nOp5stjLDubf8bzIT6B0bftrz8uV9OkZS6SRgL14LpV/NcNGs
	T44qC3kMnmENSET9l2i88jUEydBrUXjuxo7sP/ldbubA89VZrq+f5NlkwdJ7rhGL
	/QaS+w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjm26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so2953761cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985116; x=1797589916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=DZpIkTqZ1fZx19Js07W7Vrt8bWxMDS5pOAzX/0xz+f1gZKheZ/+QV6Gz1SBooSe2LA
         9DjiZ3TX4JURY2aDmF7Beg70vfOQzwoxCsUvJ32nwLYazP4xsov+MQrLc9ZY3jT+uDkJ
         HloEANXdJ4ua7I4SYLPyFDRD41J9J/GshKPHCh7O4hevMNuhrXMi9/1lJdW1bUECC2pA
         TwWNGFCC9KLRLEX7k1HoSc7XAmFbz2QhGra8cGCqoPHXDki7KKj9INpqndOIvMqj9/35
         LbKLCDaWb0CXtXgSrk+nYVsiNoCbGpCIyfIgLBIkEg2j4pvxR0C+5+J7CWNIzwSYq7aF
         onSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985116; x=1797589916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=2r/JV6+rsjE1DfbxCsTeekAIMx2ly4TFyxV/ISdmaveetkpL/iGaaHalWmhxDWrBrL
         kqztnTVA8R16a9LCLJlR/clFWodpgn2k0L/xil1tcwIbbVrcOoMRQg6VYzLxej6jGvO+
         LxHThOkYIDhRN7DnCduzAvsTW5Nd6gmOXlbc7DHwR/6GqTX0MkInI45Q0D+m4cjWzji/
         Zlu7z1Dvw+ux8ECOTHflsq8lAXuzpqRNyNMylkHujvAc0iO2J+YyIkJ61rEXirEZDHGA
         nuSiDmSbqolSpTUyFto4Gjgmu15d76Nau8HLW3Yc5Twm6QASYaVwlhuxxyY1I89wgM3L
         Z97Q==
X-Forwarded-Encrypted: i=1; AL+hErG2EF9vG5JcGLOrAPjk/yv+NV1ZeEOVi7+Dmv7YH0lmzHL+8vDsVBusgcfHxnoTyQ7llP68kzp27bzwlRSV@vger.kernel.org
X-Gm-Message-State: APuU4Z+KhLAQDJ7aJByol8RAX/QtLpGRKtLfsKfFaXWtk5xjKNl2EMHG
	uKhu0Dmo/HpOhDqYY1aW2uiLdbtnvMJaNZOhpj0FRng/NZ1DPkZGC8VdEykUTlVmm2tfQXlXhgp
	LItgE1GSoIcm8deXGbzRfDpQU4lB4mQMfkAuXTpwCG15ky+V5Hz9e67mDKA6rQcP+B0yi
X-Gm-Gg: AZFdTZcqoLEJ9iJbNrczAZx+XriPg054kCG7rEyh1qAWa4eQKCRcXqeQWbv9Mt63738
	on6Qwdvr12mNszjoKLNBcfZgRf3uNO1edp79TgUDZdSDmJmEEAxu2X6Nqn/0rq9HX1WH1XMFl1i
	5OBdo1pI7jiJBk4uS8teyrbyUdGzJshWo1vtBK/0CDeAcpvBfU7k5q8axRkSdriRq7KMMhqs75n
	SZNN3X51Xqi/OuSa5ZMAsv1Nqj9JR17XIuWAeomODkway1H4eXhvq2C6leL4iA6hoT++w1u5mPr
	VMFHdwiPJKlaNGS3D0+kSeLffg48cDZWRWUx0a6Afbj3yMwo7BJavz4ayfzf8Ot5Av6gACziD18
	e4FVpbSKEHe4G4g6ln1JGG6dpmlntBUYu/3BzEUjzEePWJ8wc80iDuNoQqkyDguwjpIar8io=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950431cf.3.1796985115643;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950101cf.3.1796985115204;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d28sm624404a12.13.2026.12.11.02.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:54 -0800 (PST)
Message-ID: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:48 +0100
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
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov
 <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
 <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX5dnEZ5RRD0YD
 XyI9qhTi+BWvr9XeklFt5dG+e4o7wDqhhrP8ZAVqZwvIgK2yp9sRuodDKuaxnI+HdsJsGD1lHS7
 LFQcunOJyvk/JtH+Shrkz48RuEVp2h0qFqBRmx9RCx9uSWXaVF13kUIZ3jQ0biczQGeYl7OS5Lx
 tmtxsOmnZIznk+GQVSZGKjpS/xPVS8y2gXNs19Xhxd7i+MuFZK+lCRSIfXBC+ZUFKnnxy7cs9AJ
 +JHiWyQV+a5srTHep22hyrUqFQynEcJN7dewUVpllqF5hxQQp+K/gX2xqCvxvJQuRu6jZLt0trA
 st2QT1ttA9wIg32bwKs5Xw7GRpCMuxBEO5nOBxogL0z18jm46zi+LjFl9z2gBiBzRRHIaXQt3/U
 b3mslzRZLrSlE7UgH6SnridkxqA0K8CuRNtTsDqpwzU/YgQZuCaqRhGCY+EMSmM0PR01pX0Mohj
 cGhE6bbkPjlYCjLwJiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX+ogBNUeO4ng+
 xstufbd27TBjUBDOXezq/qb45YKoD/EVw6wcq8HsHTErA6KbTNz/9gCvpnFos9uPodvA9viqYA4
 VhE7lk7HbU25QD6PFRyMlCQ+vaSHELo=
X-Proofpoint-ORIG-GUID: dZa2SgE9m5dMi8o1W_VzhkMnkvyLRX2l
X-Proofpoint-GUID: dZa2SgE9m5dMi8o1W_VzhkMnkvyLRX2l
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd11c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=br21HGidAAAA:8 a=ALsuQThUxScZ7_nNM8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/11/26 2:51 AM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.

Can we not discern them by the fact that the flashless one requests
more images then? (i.e. runtime detection, no dt flag)

Konrad
