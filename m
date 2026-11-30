Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019709;
	b=nwgSn5kwBuyfruepnlDUzAFUUscY9rZmF6DtVTcoREGXz+yOM1uHXPk4A2/rbBpzvCmD
	 muA/HaDkPUriPC+FvgHOscPAXRLJ5ed4Hri5ZN0qAYs/+AKwy0SreFBYIR2XtANPzfLZ9
	 1NTUocrscWxWuetE9417ULqIUdbyGTUEuy9gjXVdYWHVqK0aZKiN2OhTkXDSgVSXYNHmH
	 G0oFbNslckaBjF5ljbHm9jxsM0tleNCSiuEKOeT3vs60MiLnCAGSnjVIjucgKXiqn+EMa
	 I0XgJPs8L3LXt967HLs8EUxaUzOLGmYpf9uhmJFXn2fcwaxkxbIrIjCkJq0hE9JXRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=;
	b=0GHLqHrcYiAH6JsYwNJo7K9NuG5Rr/A7nNrY9YHbGGUs5UYhodKgZvmRpUhQ8J8GVMp8
	 t1i4FHqKl7u4O3vqDopXPWpi6jwY1YNkr+FDBdEEqT223vVJMqCGvqS9rTJfTB/9b+/2M
	 kwRtvlPwLcFVDe7XZm+HNWQ6w6D5YPgbis0LrkHkxS9AJJzYz9u+i5eFvoLxPgcZjl93e
	 lnJRvvkowcLLxWAeaRiwIUy51YUGbkKlBMaOPugWL3FpzTzKiFXB/U943BKBCi30MgAMj
	 x4O7SIyBuADYgn40eFGdBpEi+q1BGG89WtVIHQM+jpitI9U12sGScrV8NBjTic9+tWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUWRaH+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="b/82YWvE";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A115606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A115606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUWRaH+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b/82YWvE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GcVd008370
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=; b=gUWRaH+Y0QSCvQwh
	NZMk7Yl1ExQx9yFE1FNmz5bhcsM8haZ53+dOUopmaZ63yP5xMgHp5fS2B3PBc8/k
	c8v/Yy521xuKozeQWa4iaRsltPplbjmHSsmdGxqnX97WBFdE4dLjFLRjgB9oMPw+
	LOOS4eSdODuGr8uyFJLCTQZeJq0qwS0Fz/SXLy5srK5lJPxA11/nKiObJ7l56NVi
	yqMhpnGTHVwfoZ82YVGX0fTdhuwZFJkxi2WO/EBACTfuVHR10faXUNUrx6SfeiHc
	b3KxOplqmNsqWfD7w7Jev8rhBI2rlAEN4BML497xWqgylzzJvmDcWrv2ZrNUNFHe
	rui6oA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jct4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:21:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so8877821eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796019708; x=1796624508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=;
        b=b/82YWvEQUVWqNXm52Sg5ZTA1+T3mXj0LReQxiPljAO9hXlb474LH1l5+s2rGi8mYt
         DRnfwZSsnncQjWfHBSlPeArEPis5jmYOMVyqG/WQBil7fOb38/ynSzBf1pZbjB4BInrS
         A9TxTPKhBO+Lagm7VWkPv2AuUH3dZHCaqhI7YhKFcvBsegqZksQo3lYgTJPzqJdMLo7d
         SBiRMWP+2Qb24g2MC7wORfT+OWucnhLLwCZ8KfdonU4JCp3OYhbDUUelnXaDYE8VZPnP
         MCWzAFwMey6VWbCh0UZUqTtcKYsHGCfrdwLpb5C+DhtQMlll4q6MSxqfvzfwc+X4IhEJ
         toxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019708; x=1796624508;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQMIsA4jEDl02UdnoxbxF3N9ohLc6LCQfQNfZJhaXz8=;
        b=bqrFkyYf4AQr7vZeD7kHUV0BlQ7SobXlv94Kailea16JSKYGoAahF6DzioW2loKyDf
         92Rq9FbZ/0MAu9ApIDWb46r6hpNWz8dXDENA+6v/M4Q7rYp6H2nMmnfHe4MA+6SKa4Rk
         kGswSDMt4l7JyRA83hFMgZcDcz1LwWmZYGS1bcgNRGuW/kvAYhjiz1UYOHtXoQtB8v2G
         zO60twNFHC15UGFUsnojuE7Fdj0OSsr37JE2y59sAwkXC4hjOwzrWXejFDvrNVgyLO96
         blBhumLBvvjRQaeNql29mf3/tIZzFKZbnwQyv7VRoPEN3kDOBHmBDbBHs6OoCe6eZzQJ
         Vlxw==
X-Gm-Message-State: APuU4Z+uKaA/aJQsUbI+cALu4Kp1OeMlBbyEV6oGnnxBVOv01gFp5bMv
	iGGmBAI7s7OCORSIFIRZ3FfvcYhABhJWz3nx9h3yNiYszUOUxddK4yHUkaexOXR5nDEVzNjb8h2
	h0Im0q8KX5GMm6d2CjgPHDepe2xbLtMusdndL9t+sLGmiOe8/7RRFxvhReb8kzzLDYMH2
X-Gm-Gg: AZFdTZfnjzW3JYH7VCetsL/+6o6YzR2dWuxQAqItyreIrEwqwK6aMmtb2z+KfzCzRiB
	+L2P2leZHnBpuNFwvhK2/FvMOffn0wHX5Xmmet80X7Uw92WovVqjirGG1l/RtkBGE0DS9MLYIlk
	SCJKGt+rT4XK/0aNUwA13KfVF4KztyQyLJf8R/+FeYYLSc75/tU2KI1FE6/pDM1/IEC5cvTGfJG
	dgdfrMiIGs9dkwaHs/zsoFeuQDaHMpcfbV9EwBggAJQuN1OHYfKia0KKCDhRnA+9F20LmfL33fJ
	e+PXiXanHztTmiDduvV/a8Rjgym4VpwYq7Szjgk74f+SYaRcGKCqnbRbwY3QodKep8MVJdFzeRU
	rsIOqN7Pz2jYVgfB+OrkTweEBktZB7KcwUwYSxsEm7PJTGVj8jNuxsx+9uwGoAeGiuFvkPewENy
	2tbtA=
X-Received: by 2002:a05:693c:880b:20b0:386:b025:1e1e with SMTP id 5a478bee46e88-386b02522d2mr23834253eec.16.1796019707500;
        Sun, 29 Nov 2026 22:21:47 -0800 (PST)
X-Received: by 2002:a05:693c:880b:20b0:386:b025:1e1e with SMTP id 5a478bee46e88-386b02522d2mr23834233eec.16.1796019707019;
        Sun, 29 Nov 2026 22:21:47 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm61226059eec.0.2026.11.29.22.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:21:46 -0800 (PST)
Message-ID: <329ba191-eb00-4eb2-89bc-2597fbe5a4d5@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:51:41 +0530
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
Subject: Re: [PATCH] soc: qcom: smd-rpm: Avoid out-of-bounds write on empty
 error message
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261118-smd_rpm_oob_fix-v1-1-e233c4262caf@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-smd_rpm_oob_fix-v1-1-e233c4262caf@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PS-Oh7BBusle5jFGW2_L5nz44OkvmD19
X-Proofpoint-GUID: PS-Oh7BBusle5jFGW2_L5nz44OkvmD19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX1AdovojXiizp
 /9t7W4iSbFnQNd0JOlDsFcd9IwvQBaOGE8S3O3drIZYjKAIJjwXZCb7foBgIPA+uQrzblG0FgW/
 XM6Ka/3+zhGgbeWhrtCw44LEL5RSPc9FYD1eVYAq8LT/bqDT6Euz9IOLFo3Us7dwiFBEZLA9QBn
 i8tUcCTlz2W2Afb5H9v1JmyXVT2yOz1qXARxLEjQ8t+dYaZLMtDhBj2aplOD2u5m0sRHA4Vu5jK
 kQ6x8VUZgse4u187tvZgBfrnEXWl7Q+Bp7NsjMtewkWhqSLEE8ET8YpbjKSbzU7VqTbQ5sc9emc
 7Urj1IeW0RIxuMX14u6xuGB+W0bUJ+oDYpyKMoNxECUrU1nkppuYuDzt3c68dRqL1YGL13myxvy
 WcAcMxL6m6cdhDML9OM/5ESkEMZnpFgQ6EMKX2xQeb9SKmTbBvHoPl3UZjgqodKoXRqBe15ogS5
 A4gHaUXL+i1ac28l6ng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfXyFJuDY6vuS7f
 2AetKEJ3rSYGOvg8IFR8Zv9PcnczTG8ObwAGbiF17cxZDp1NKABUVGGcyCIhN3NbwhYvsJr+Krs
 C7yaoVt6T1UxooNke+knixqXeLXX0qI=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d15fc cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qZvRZ_UZ7Q259eoSVJIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025



On 18-11-2026 18:19, Sneh Mankad wrote:
> For an error response the RPM driver copies the error string from IO
> memory into a fixed size stack buffer and NUL terminates it at
> msgbuf[len - 1].
>
> The copy length is derived from the message length advertised by the
> RPM firmware, so a message that carries no payload leaves len at zero
> and the NUL termination writes one byte before the buffer.
>
> Treat such a message as an error without inspecting its payload.
>
> Fixes: 936f14cf4e67 ("soc: qcom: Driver for the Qualcomm RPM over SMD")
> Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik

