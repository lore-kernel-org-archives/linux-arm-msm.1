Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042236;
	b=qW+Ba1Pp7I00toidqlDLAw+8rf7nYnFZQOo6Wu7DphwVpFPom+PnNfB93CUznSrRoIvw
	 FURekhABRoE5VBY28P+1hUPG0TuTGJFTEq8B4hDEBtqZHk6iJS3L8KrOh4FIKfiAhGVTm
	 27XIrqomVn1lt8ahX+n2yhEIOJAJIkA/YCe+3NrMOpJmypnj7CBGcgXeg1tYxtufacAyx
	 sIUi1W6c8fBV7fvYqWMel/x021IEVWMotBQONoz8BKrmOqBTCOZvry3AMDTTAg6zqrdbK
	 Sy2LXpwbQ2WvVNYd7AlOL5Zqg2202fSORMOHV0ba51AFDUJnRSC84jqZbu+//EjSIrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
	b=wsgSrNzohAFunXKgE8//uviQtJDFB9CJZwRiusMAb4SYgDuiks8UPuSxthWe4yxV0yI7
	 aDe+8udACUENI6pleiy+mHffoHoKsuNcRjK9zq/PO08A3LgSNmUBGegY/m1TL47EcknPw
	 pj4dZZn8hjHAUYlp6joffgUXdhE9i1hh7nNPzKLeJ15GhdtN0i6tDBxPL1MC1GSINkQEK
	 LSbCUX2umPckMcpG9mPlX3iMsXXIJkk8Ta9HK9Zi5w5SExT9GvUyG7rbX3k1qaQBt1qdW
	 2qcW51nkFrOKNWxlNQuyXDK2HQiBbjl8VGviOIS7nOcwu9dFhaEypCTf36fh0slYs1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5CgdA0W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTFfWp0+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DFA606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DFA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5CgdA0W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTFfWp0+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XkfJ3935371
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=; b=R5CgdA0WZyOE09LJ
	Mup126kE+JsY2tVUsx1EGF02l6vp6AeN5c8SdDvzUgF/9dKtKnJ1O16Ng6ebCvkX
	MfTQ/obFfdOApM0Nv0VbRreKwPXaN7xmEl+VP1fiAOyO2bH6LdUr3oeVgduKdavH
	9UEiayQwHH6FaQ7phq2eXfBhO0fYM23qIqNB66tU+YRDb0wdzn7MurNiZUwdwjDr
	dlNQi+uwC+IIHEGiPRA99ScWyKNPzpKFnkhoBZfHXj9hmIkZk6KcA6HU/V+QOlA6
	Q3qK9NpzINvtRdbNuO5ZPaxvGswdX/i/q10hk/qq/NTOwZhrvYDUzTjjgsh7rOu2
	LX2cfw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjte1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:37:14 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecf0967947so451513e0c.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042234; x=1796647034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
        b=RTFfWp0+boaLQ1CTkb8+UpMsm4MzcR4fuNVQqLw/7u1YtG/4fc/DczJDZWRgZhyQDQ
         Osa+Suukur8hAOFSCw9vraC5gBTzXzTTr4g5QkNzXqOF1v5vU4l0mCGY52dHH+3Qf2OB
         v5cLEfG1ehocS4JkSI46PMG1zfQQODgk4YKPDXb3giNzfLlG9tieW4XWttjIkV8F1DGx
         RfkpO25kg2jXdFfZNBtGL97CxbSFeY+7m8TG4trXyzwyZguz0tU/VSqlzYNUo8w8XzG+
         WxR/smujILIqINvB4HYiZI4NYlHy5uRjmdK1py4P3ez4mHjxIdMpRvF8grzG8FN5CF0U
         gOuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042234; x=1796647034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=meJZdhAL9RaftHZen0n2sNYAWJjVQVrWPKYzHDJHIbM=;
        b=hIZBCr/dv2WBy9QVTQKrE1UnMeid/erg/biQYyI6w+P1krqTmkXdfMhJ/OuH1qR9s3
         T956KGVagxoJe6N4Gl5NIQLZ3tAqj8QoLIxqg7BGzOwPxuqMXh+E4aKzLLeejlfCW+YH
         XSr7NaPJCgtL1Du7XpjI6m9LNh6XLyfqiJ4oXc8Wlv92pO1A16RfR9k9r5KPzfhUk464
         NpYt68yBf9DTg19ycZb2ndlZj2w3goPM24/SjQVewpfWU7ylJ5P24yJQDAfck+sqfhsp
         8uSxtkZtbcTu7dxlmkljb8aSSI4eyTNtvh5UEvSGdRVQnOb2wMLjPivab5ZiMdvqD0e6
         6StA==
X-Gm-Message-State: APuU4Z+CNzpMus4/eolLtXw13qBNGaKpVavMmglDViFg1rgoJxJ+wPFl
	xFcsqGIsDxQK9P97ljFp/eRArcsusCuuFqKVuj/ZJBvqf41660pRPzElN1tEJj6NhzcQB9Q8P1/
	JgcQ6BGa2U6vr5M4Ugzp82pghIXMm9hi//5cgscr+YEkvN8xz6hcyuU5YhprDJDiNWOWX
X-Gm-Gg: AZFdTZcBXldScCuasi2IxrZ7p4jwGCaOknZxj4p/7JRptuNedqAhY02DmqzOuLZriot
	B5LRS52lgBPlWK+DOdVRheWZvBfSFYjMer1YhPtW9Qr1qOauZtrb0c2q08IaYoI2y3uqDBEJ5nE
	B9FTLpB+/KAbWgrLfZlDBpMem4kPvnc5k80kk97VEPpKwG1+dS7YAilyCEGc3SaAgHnEivTH1FU
	syv0nIF/s6CdW/2vPHB5ZgZyEQwpyulAw9Y7tA/AdjWrKjq7bPxrxhgcJA4Xq0nfKYKpfG0ORvU
	Wk27dklA32oFzfyOCfDU5Pphj++12o+uT1dW5ghFBXyKwUquVbD0trDU6O6fHkNe3JE/ozzd7EO
	+5X3hNNkfUh8AGl28tU41e7bT+x+/n0CVSLbWLiNJCc3JE0mzpdlHJ21+nJ9pPHPlfubiih8=
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24362591e0c.3.1796042233772;
        Mon, 30 Nov 2026 04:37:13 -0800 (PST)
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24362529e0c.3.1796042233261;
        Mon, 30 Nov 2026 04:37:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419b7sm8213328e87.55.2026.11.30.04.37.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:37:12 -0800 (PST)
Message-ID: <de0ccfef-ccff-4a8a-83e3-a36822fc3d9a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:37:09 +0100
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
Subject: Re: [PATCH V2 2/3] arm64: dts: qcom: lemans: Add CQE register region
 for SDHC
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX93LVNHOzblAJ
 daS7QpyaqrYOuDOcmBUtnJaTpmmIDfn2VeQdurrJAZ0Or5YITfku4tKetfvFylWm+wVgBLoBXMY
 SiKzuk2cL/obAkKR0fG5lgBT8FAdWGF8C2lrfkqz7cQqX5LWqkfVk/v2xJw7hdhZA/q+C0GxZ1r
 mU8KlS0pQBNujtqdIYavuLL2w7z7q1YQSRRBNrTVCQNshwWP5ObnklgR9bTpkUbfJr5dmxplogF
 m71np7f8MBjWM5IzQTwyEk6TkadWuS0wnc7nvlRUIVdP+fv9HKaYB1PgTxRUxPXAV/LsXXBIxnW
 44eOjt6N1l/Yx4oQVsBa2m7e0UHaEyWtoE1P/35l73gnz0D9OqhnFwwWcKaUdwyOUEv2zvzBXZJ
 jrvhGfH9vMhfhNHn6QwsDARHtCljb2GTBLYuqLv2BVkVWd5jNd6G6QCZtJMf7bYZmp/o26RfV2M
 DLABxOrzBn+BMX3mwbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX8DSn3Gj0p9Hu
 EiXkJ/5k96xSLGZavzeGW1JsU6KUq8WIK88wMAgwcNLg/SSEj3tIujIx1g0djbvo4DvPFAF5wjG
 j/GyNpUBkMoa86PS88Aj0mbtXwFOUng=
X-Proofpoint-ORIG-GUID: uK9mBc5HmH51Pl0tIFDnVl6SIDAKbyN_
X-Proofpoint-GUID: uK9mBc5HmH51Pl0tIFDnVl6SIDAKbyN_
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d6dfa cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=x4N_RB_AA9w6VKicjzwA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> The SDHC controller on Lemans has a Command Queue Engine (CQE) whose 
> registers sit in a separate region after the host controller
> registers. Describe this region in the sdhc node, along with matching
> reg-names, so the sdhci-msm driver can map it and enable command
> queuing support for eMMC.
> 
> The controller also needs the XO clock as a reference for its internal
> logic. Add RPMH_CXO_CLK as the "xo" clock for this purpose.

These are two disjoint issues, which could be fixed together, if
the commit subject was 'add missing resources' rather than the very
specific current one.

Konrad
