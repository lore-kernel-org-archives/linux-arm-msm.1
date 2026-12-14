Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261121;
	b=ZK6rqxY8btsJkBnNcHSdm7D1D7c8RkaM8Q69vnLL/w+D0JpvCA+U/IowTHig7z/90JwC
	 DoOaNgSbFV9gfGWbhhMDkv9jW9WyMKwvH8ytcX24vlCIQitkXBRUU/oUrLTsYHoeyWCKm
	 MxNkbnwUEvhAvanNOc8yOuiGkvRT3X8Mv2f6tQ6tEwJHAdwYsm3HFUYdChQyslR6KTbvf
	 A5eAYNrSsqfKFGrKRDj1MMQcHMzd8C+UTQnRWgjNKrG1YMz6ELsW0tV0UIrJnNiYXRWNu
	 DlQ4dlJEEzZldj7fOjSNmPt5G4MZVqQRnGWe9wBy0JuCb9kbHwUYOz8PBMIoIHj4MeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
	b=XarVY4889ro94oUqlYe/1X2sDMAot800To3BL+aRGZKzFG1UVUIjRyYt024QSMGbSLqO
	 0bELoDYk8xMnncB/0SyP1zruKtgHEszd5K0h0YGpODODcHWKW+HbxA9UZ7qj1CyB/lLab
	 Q1DcyJnQEsKYfjTCFPbMpAu2HyUGm4hQIQg3y1vjYFG/J6wKCIrol+FROFypatj0+Ta48
	 fn/eSq+7AYYs6rVN4UfpvHgEqfILjtbCEs4KTaGsfucS2nEb3BQTiU6BIoWVpIwzp5+AO
	 QfGf0t0pcbazdPCj7wpRqGfL1Kp0CYg7BIujjSOvlo9MMo34JI7grYtKmlajrPKBWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfycPcZz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3nxmkiL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE73606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfycPcZz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3nxmkiL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkGMa063446
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=; b=jfycPcZzma6PZvNL
	HYcnq1CVKbLEXYi5AcKlsavOh2apIuCqwqtFdTd/eByVnL/2wxfA6H1qaVy93Pyk
	3QreTHZd9Lm9XRPyTencpGSAboP/QM+fvce6KFfAWEPzjDmdOyfJ+s0UpKjzjfAQ
	0JIeKfnqQH06v2lB6nO1eD6JS6fCk0Kfi3tCPMp3Grs2lcur3NHCTSQcQPJdanYk
	ZdXust+vTA5pHr+D5J5UiVXy5h9OAJtfahyZdX5WMC/crJPNW2fAA1uEfYpua6Yq
	NRZc6ZEWC83eXcUWtd+eBNNSId+zJSkdwDGrTh12xGXCTYmlZ4GUibfyHn3EBsMt
	mlqRRQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch2am-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:00 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so155778e0c.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261119; x=1797865919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
        b=A3nxmkiL6afWdTM7qn4P1rTAXxPY3xLykpyxydVPJB1ofFLrwDGWHe5r6pKhUhDDBP
         bRAY9q3A/XFcmKtDXKZr3e/IZUkulIPDRNUkS5ALht/7OhmMsnFwIFuLshs9ArNVDclx
         7IJG0nTTmRlIFUcrEBg/cRJ2dNSklJ4LoGbSp1wbO1ngh1BqinxaflrB79iyPoQaa+dM
         DGAVHcV6ynkMj+0KKYq5I/4OVwkIDHkACXKrVKuje4kv0FTROwqJaiYLC04IgFCzhH3n
         d7WhCYb68Y7MbmGs2ZhDtwr9f0IyB+yUoRadUK0DFwl5t6qNVer+ZvhS67zUrg5Yugqq
         pZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261119; x=1797865919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
        b=dWLZJ2AbmJ41P5lVx/eOVd5N3jo+h9i+2NVJUVxSjUzLlJlXQsdJF3Zoz0iodVst0x
         zL7Pcoq0nnqydySnuq9loSThwWeNZabw2C/9iaAZEICnSqmNdOxi30FxPf4rKz1f2T2v
         +/5QbJFmseyVfYrJ6DEzFPIECz6j5wa0TW6Gw+1jm5/5QIS+58m/MOk4jskvWQZW9h92
         G9WALPcFBeiwXn9T1CsBevZ7XVVOIOhciiabphA332A00koG35wSd/UzPPb47wKpUs/V
         VcBgm7hTUqW5aiSdnfij2fVIYJ4b3zWdHsEBRHK0iEPnet4YNBJkCFbNpAYo1MgCFVp9
         QnhA==
X-Forwarded-Encrypted: i=1; AL+hErGT+bK6VvZi+awvHTPjFLBxNXxz7x3YWCT+lDCYOWNeuTKjQEPC0AiYIrm4zEgWIFH/3H0qQz4fLL31xwV8@vger.kernel.org
X-Gm-Message-State: AB4q+uE9WvUKwcdhvG2zlVF3u+iCXoUmRu7Riij0y8ipk4OEoNkbW7UD
	Bwpps8vpU7DD1KpHaJkWW3xsWar5PTWPG85Mhxu/Dbe4m5X7WiK8TurrxbRqqu1AUaUoESodKaA
	TtEsUktfTgn39I9zTB1BRmoQyeEpd3oPBvCjPKzz3h6CDReZDxq0TLpiq2MsIX2yeeDRk
X-Gm-Gg: AZFdTZeZKMaVhUgEOUpwEh8MigQ6AV/dNCRj+VFU/sY0fFKw32k7khgHGNeW+WlhBQx
	tf9BN6JLpoYbhUbzxG+0t7ZMw9JZ5p8PWvjmynanPl3/C7rJhAX7Bye0T84zh7ZyehFretvzKdu
	5f1Yvkub9VzBmsMe9IHEmdMh1UdiK16otLmt4++5vJxdW5qlmZzh1XSmm8zTmWqtMT3hInZVmAV
	z4lAc2rsi9zodk2vc5udh5PwqofHAsSQegx29iM/RNhXKuKJuTLFufCyukr/c2vC91w9G2HGQSy
	hxxgFUW8KE0ZnSkljHoXv++36EXhMwUoGP/g2ex11xeE9oDXRVdSqjqKYTz617i6CMyxKIaNm6T
	7mfdTFUWqAqJDK1biVlD7YCUHv/OEQd8pM3ARK8w4zvpyL6Ogxu9lpxE4U7jLJuku2ocuEjA=
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5146672e0c.1.1797261119444;
        Mon, 14 Dec 2026 07:11:59 -0800 (PST)
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5146610e0c.1.1797261118851;
        Mon, 14 Dec 2026 07:11:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788eacsm191210466b.27.2026.12.14.07.11.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:11:58 -0800 (PST)
Message-ID: <45dc50c6-cde9-4b66-ac9d-a0c73100426a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:11:54 +0100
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
Subject: Re: [PATCH v3 3/7] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, Zhendong Liu <yzddmr6@gmail.com>,
        Jameson Thies <jthies@google.com>,
        Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-4-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211161608.1773-4-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hS_mv6q5ZV_T3FIHOH4vjMhZnD-Jw5Qp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX+scoRNl9z8+n
 P0qGE7mppX2AJvSmdevnm6L5NjtavKME3f9Tcwp0OFo3V5gX6cb/UoJH6BfTyFELQQSyfXXVBxe
 2Ni3AFL8OD5QC5dwBhiUDsEDfXvJNzwQi0sKdGwCQAKuby+fmPph4FVLTeiGEiq5Wi0RB9HTq6B
 SIR6xdFgvy20GVjEvgwSTe+fokxOgl23bZpxsdl1zeoLzLH1zSI+uPaGsNohNVlTdRKut9/2glg
 HrQBnat/ZnJEmGAzvKapw/ba0noHKNQY61BK5J4JSGdk9ndTIE//Zw/KxQ7hmRTuyuxF0O1n6aH
 bSOVA1Oth8I5I8ni+2xdGVuXE3AuYtm5deFVvrDFrBObOjQZyJ/XxPXbAV8n1m+Mr5oDCOFNFHN
 oDVxVUSa5XRU/L+xu+ezS7m0rtR43S+g6rINph1KYVNKI1uTiUYD251/QIGPfvI1feejHonD7wT
 AUGrNbK3xRyZLDIqG9w==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b200740 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=_PGWNOzAHssHZ3qkpO4A:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: hS_mv6q5ZV_T3FIHOH4vjMhZnD-Jw5Qp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX9CHGw3AUl5SB
 kB3V+MmJAz0pZcnjtM61zdDTCSKzza+6bhsT+NJH+i2Ks1PW34NGoNFCDKb7+k7ku8Q7IFRHeYg
 a6XTzHwdmC/jWuxLmuKeMJkndoIcZLg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/11/26 5:16 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before
> register_work runs, the work sees the service running and UCSI already
> registered, and does nothing, leaving the restarted firmware
> uninitialized.
> 
> Record that the service went down so register_work unregisters and
> registers UCSI anew. Re-read the service state and clear pd_restarted
> after ucsi_unregister(), and only mark UCSI registered if
> ucsi_register() succeeds.
> 
> Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
