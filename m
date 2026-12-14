Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248212;
	b=DS2V/ESjl0cHLZ+MLscJagqDR+Cr0U0xywNfZxZL8bQcVlP2XPaLiL47vRLKuVPOtYJQ
	 58HSPSCVRN6MxK4Ea96Yp3YBJ3HzzE8Z95yQFO/8ILafnUAoTCga9CMIqPrxBLFSfx8Au
	 I3Wmmj79KeY0/C4pLGWEFAWZ+gLhOev6yf4o80NGdmj76coCkGW8Oov7ZPW/zaf/wKP+B
	 eU/5AE1Vm8azfy/vxUjBskelE8sPsAFxwikNwtadwqBA3TF170jYT4kojwjcTx6C6KdNL
	 QL2ZjUuJloNwiBuhaOItJtF7BCSML04QFRh9bvGasuZpwqXXsXvaEDVNjx4I5v2vKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
	b=ysZ+IXtfIlrEGnG6EIaJOQUm5vRaJ/XiKkVjpqetcTtQ5T+c1PZ3IlkSK+8XoxtO5NpP
	 Y5zPlMh052FGrKt5XRIi3mUx7AcHQj+Wf7mwf5dHDCSTrgAzm1SbhdrWGFIFrpy11koS9
	 ePsLMG6pW1gqOZ3k+IlOCJ3O2UQkdBPlqCnRMM8ocp2nWehATn7HJLturm1HOIwtHd9SS
	 7Hb72dbSQvOVI+P2iuEG+yiaZXebXfbqZTBK6phavakXU6El6xVjTVNJ8FFxU/pBO6ogX
	 eIXl8WkmMFMTsk93Z2MJcyo9ZXZhF80YC8jolvsh11WtYRDEzfJNvCaRdc97Syj3jlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN1P5l9x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNSX0U66;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E92606A69E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E92606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN1P5l9x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNSX0U66
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHj7W2785396
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:36:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=; b=mN1P5l9x7r46kUvp
	Y5456ws1/e5AYrtLW1nIBsFSRaNF9mpusRS/eiNaKas3NT9fiKYHt5njWzDo0MZs
	RhCe+gzFiG3uuhgBdkc2i3AGBtYlyI0trcC3Bc+KWeoBAonhGaAKBKF6Bb3Bnxnn
	oZaaswrO7bD88iIIx/iAC+84lz7H588uzjBelhV9rN0Eybi007TpyR6PHYzsXzd8
	dkbU+L620eVtZ3/B9o5pikn62x4jATxWejdTbAbSBpMRusgiyh1V4oy9iF+P2G1n
	dijBcE0O1JZKeG+lHXkuhDv/Hbm3bRlnMWyTZmVNuAYoknKZSRK6pecSvIo8w593
	14M8Og==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gsasa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:36:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso13748085a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248210; x=1797853010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
        b=CNSX0U66oUZFv9ti4SOF/6f1Kz0pRT4HkEPDaejkxa5NYSk9KkyTnpHM4o/buAAGBI
         ALEE65aKZ/qJmw3FvNWyzmg6q36oXSlna+ozMaQKFuj+M8B/ztKXZrPU4mEY2RO5myZ4
         I64OH6G2njb90EfV2b9rIwoTIO4a96IB55o4QZPq4/EaJEajqEDa7nDsz46rZcpTibCz
         i6/BCA3vDTl6uQ+YHwL/nQHPJaDSiqGsHAZYydaQ+5CgoZrnSdL2/2Ev4d7Xu07pFvYA
         XYUEPZWNTutGOuosmtApMNPTXl69eEVfDC2UPXt1Zk/ibEuyJ4gSP1DTZi/nbxTKJFvh
         WkVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248210; x=1797853010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cy8G4h/Riyax6GEJaA24drgx1aRfcX2R3x7DWjuUUxg=;
        b=Pmpo8PwpFCJmq1c21Q9jYIgr/T9UOky6BQ/8YFyv5bY4WT09zPpHk8EoKqZWMDLHOK
         3SZthJep6xJEY4CZy80GNhJueerf1QkUxtqTQKcS8MiimJdmdgROlSVsza8JEHieRMpS
         LegmhNtCIwKNmDr+XHalSdJPGTvHG7/OzbPye2pr7N4mtNDa+aFjhOb7Xc2uNqadz6Kb
         wKvllp7+UfFnjzGDbHq+QX0/rB346gXS/T+Ei///8ehiEBWSeLoHLc90bBYljtpdLFb4
         92++c10BII2geoUgjmpo+dayorDMEjQZ1+P5XgqPRQiwTcob+Lzia5os0ry4BCV25tC9
         snvA==
X-Forwarded-Encrypted: i=1; AL+hErF+Sp5kfmjcM4axz4LwnCMouKpG9xgXwN4c60q+Rc6PvehTW/TO9sNdXkb4kBB5qhWcYeOOUdGbRA4srDrI@vger.kernel.org
X-Gm-Message-State: APuU4Z9ARXVh5re60+ilVyyau6M6kkBBITaE7Tvl4ao7Q/64PKkaBLzg
	NC3ZJT/nngKrHaL0PlrdyAvKf5K+AbWCjyUZ+EWm2iN5SYUwLsD2IgWLJuPAdHCIet/Y67HSYzW
	QmDa1nk79j7hViqQu4xwwXkjlDydhVLOPlZ649w2GBpD5I4PUyqYBT0luSnBDxHDA0pzpT/YbDP
	oR
X-Gm-Gg: AZFdTZenk2Sl2galIwrj91NSwDtDR5iafc89/HsZo9UDkoSfm8zWFh+d/qNvPyDOaIU
	GZPxmulZGdMlm6J3H7qtU4j3iw+x9rZbpvOnvjiqrjjC212A51zRVE+yq2aei7C7uAo1upduFMD
	5ws3Ykjv5HmFjkJSYzG3CAF/bwVF47uIIIn291NcSZw69H99SSy7asfrpv4YjAgoIa7mtOkddil
	lDQeIbxp8KQDN8KlT8ct14MejWwxc9hIbwtMVOyAVnrvATxzWw2vv0RQZYmGL0L0Ku8+g4+0eTK
	kpTcbHzR/3uRMEaHTlmNQ7l7mYo4QtGksoV+nURduCLrT8FSUi8MrTr1T2p0boWtYJNWYF0QYHN
	awaa+H5J6cFpYdkHAP8nfk4wMDtOvdGWUTSeqc2ucQuTEMNsaLzsXWuft4kukFUmo5fjCI+s=
X-Received: by 2002:a05:6214:d41:b0:921:2308:9a40 with SMTP id 6a1803df08f44-923ed422412mr228951466d6.5.1797248209984;
        Mon, 14 Dec 2026 03:36:49 -0800 (PST)
X-Received: by 2002:a05:6214:d41:b0:921:2308:9a40 with SMTP id 6a1803df08f44-923ed422412mr228950946d6.5.1797248209326;
        Mon, 14 Dec 2026 03:36:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm168280466b.66.2026.12.14.03.36.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:36:48 -0800 (PST)
Message-ID: <01f61f1d-9e64-41bf-95c1-a8b0dbbc495d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:36:47 +0100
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-geni: Add panic notifier to prevent
 transfers during panic
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-0-d3011344fee8@oss.qualcomm.com>
 <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-2-d3011344fee8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-2-d3011344fee8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX8Nr3tA99A5Sj
 ZFn4cEDompZTsBH9LnGwkUJQSE7yMCBpEAcMlIuH8M17Od7JHQT1Ry1gBWvJzkhI0vzt+SxEhaz
 R2uZEQaTyIboQM77/qu/5Xy8Nt3IUwCGMPjyJ9tWsc0ubPJXqqstz0gquASjiuTQlzQ5eejDqJx
 BAynrg+eEIplRLXOXPJWGuzl1M+Yk0HJ9jgao+8uX+EWnmoqbID8KfKHqCpdytCZmM56FuHGzDO
 t6FoTTCSCgNC0LgSgRiHdQTTOsRIWnq31iD8srYm4tmVs0bn0Zz53cOmzrI8W995Zn3umnxDdfQ
 eMzkXnIpcMhs3wOte3A1+196sOrUOGgKn8GX4sJLk9smubqnYluOWU+3OgSazyptDeZVRgHRum/
 fHa8fFgzBW4b0SHdquGKvZZjfWmh32TBUlS9QDRWiyapUU5gxdiFqhBkxjZrUilAuU+m+731JuS
 +XtUcgLggvJqEFnHamw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX2FyzlhUqy0zc
 LfUK+PwygYIc0SRX/8MJ8rQfSsZmNvvariOIMoZPGrmLUW8lwLb9fVYPGrlm/i6xrbGrcCQ+QFc
 BGETYCSq81Sflntl7EHnVuJI3N1UhWU=
X-Proofpoint-ORIG-GUID: qsXzjdBxzDjND8WJsWodXhGnFJK1Ptti
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fd4d2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=_Oor6WWTAxJwaDdBMhIA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: qsXzjdBxzDjND8WJsWodXhGnFJK1Ptti
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046

On 11/6/26 3:29 PM, Praveen Talari wrote:
> When a VM crashes with an active I2C DMA transfer in progress, the
> SMMU raises context faults as the DMA engine continues to access IOVAs
> that are invalidated when the VM's memory context is torn down. These
> faults can affect other VMs sharing the same SMMU instance.
> 
> Register a panic notifier that calls the same geni_i2c_quiesce()
> helper used by the shutdown path. This marks the I2C adapter
> suspended, preventing new transfers from being initiated, and
> cancels/aborts any transfer already in flight, limiting the window
> during which the DMA engine can access IOVAs that are about to be
> invalidated.
> 
> Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> ---

On another thought, shouldn't the GPI driver take care of
quiescing that hw as much as it can, instead of wiring this
up in every protocol driver?

Konrad
